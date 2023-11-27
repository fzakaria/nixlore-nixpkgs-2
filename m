From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Mon, 27 Nov 2023 18:06:57 +0000
Message-ID: <249523.c1828359060@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1828359060
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this also fail with the `TypeError: Signal.__init__() got an unexpected keyword argument 'providing_args'` error?

What do we know about this? it seems like it's [django 3 vs 4 and a dependency called django-allauth](https://stackoverflow.com/questions/70466886/typeerror-init-got-an-unexpected-keyword-argument-providing-args)

I'm getting it on both 9 and 10 right now, currently trying an overlay to this branch
```nix
inputs.nixpkgs-seafile.url = "github:greizgh/nixpkgs/seafile-10";
```
```nix
    overlays = let nps = nixpkgs-seafile.legacyPackages.${system};
    in [
      hercules-ci-effects.overlay
      (final: prev: {
        seafile-server = nps.seafile-server;
        seahub = nps.seahub;
      })
    ];
    pkgs = import nixpkgs {
      inherit system overlays;
    };
```
```nix
{ config, lib, pkgs, ... }:

{
  services = {
    seafile = {
      enable = true;
      adminEmail = "quinnd@riseup.net";
      initialAdminPassword = "test123";
      ccnetSettings = {
        General.SERVICE_URL = "http://sync.quinn-dougherty.com";
      };
    };
    nginx.virtualHosts."sync.quinn-dougherty.com" = {
      addSSL = true;
      enableACME = true;
    };
  };
  security.acme.certs."sync.quinn-dougherty.com".email = "quinnd@riseup.net";
}
```
(some generic boilerplate for acme and nginx enabling is in files shared with other modules)

Full failure:
```
warning: the following units failed: seahub.service
× seahub.service - Seafile Server Web Frontend
     Loaded: loaded (/etc/systemd/system/seahub.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Mon 2023-11-27 10:17:56 PST; 328ms ago
    Process: 297574 ExecStartPre=/nix/store/qp0h2mp6plbqi15jd0sy8pgyy6xvs274-unit-script-seahub-pre-start/bin/seahub-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 215ms
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:   File "/nix/store/wczpdbv51qfr1cl076v69shcvvx6p12r-seahub-9.0.10/seahub/__init__.py", line 2, in <module>
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:     from .signals import repo_created, repo_deleted, clean_up_repo_trash, \
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:   File "/nix/store/wczpdbv51qfr1cl076v69shcvvx6p12r-seahub-9.0.10/seahub/signals.py", line 5, in <module>
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:     repo_created = django.dispatch.Signal(providing_args=["org_id", "creator", "repo_id", "repo_name", "library_template"])
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Nov 27 10:17:56 a-guy-for-a-thing seahub-pre-start[297636]: TypeError: Signal.__init__() got an unexpected keyword argument 'providing_args'
Nov 27 10:17:56 a-guy-for-a-thing systemd[1]: seahub.service: Control process exited, code=exited, status=1/FAILURE
Nov 27 10:17:56 a-guy-for-a-thing systemd[1]: seahub.service: Failed with result 'exit-code'.
Nov 27 10:17:56 a-guy-for-a-thing systemd[1]: Failed to start Seafile Server Web Frontend.
```
