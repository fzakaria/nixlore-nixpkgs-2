From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Mon, 27 Sep 2021 05:51:24 +0000
Message-ID: <136214.c927551628@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-927551628
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this something that needs to be reported to upstream (awscli repo)? I don't know why tests are failing without patch though.

I would disable checkPhase with overlay until the problem get fixed in nixpkgs...

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      awscli2 = super.awscli2.overrideAttrs (oldAttrs: {
        doCheck = false;
      });
    })
  ];
}
```
