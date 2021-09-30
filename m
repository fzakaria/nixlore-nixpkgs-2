From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The interface of the Dokuwiki module has been updated without providing any migration hints
Date: Thu, 30 Sep 2021 17:44:47 +0000
Message-ID: <139853.c931532706@nixpkgs.nixlore.dev>
In-Reply-To: <139853@nixpkgs.nixlore.dev>
References: <139853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139853#issuecomment-931532706
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur I took the concept with support of multiple sites and webservers from here https://github.com/NixOS/nixpkgs/pull/84446 and it already includes a migration warning:
```
{ pkgs, ... }: {
  services.dokuwiki = {
    "wiki.example.org" = {
      aclUse = false;
      superUser = "onny";
    };
  };
}
```will result in:
```
warning: services.dokuwiki."wiki.project-insanity.org" is deprecated use services.dokuwiki.sites."wiki.project-insanity.org"
```
which is fine. I see that you're using `services.dokuwiki.<NAME>.enable` which somehow got lost. I'll have to add it again and that the deprecation warning should work as expected.

Thank you for noticing!
