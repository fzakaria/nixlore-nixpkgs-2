From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage: support pname+version for wrapType2
Date: Thu, 28 Oct 2021 11:57:27 +0000
Message-ID: <143347.c953775122@nixpkgs.nixlore.dev>
In-Reply-To: <143347@nixpkgs.nixlore.dev>
References: <143347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143347#issuecomment-953775122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it should probably throw an error if both pname and name are unset

It already does that but in a not so nice way

```
error: attribute 'pname' missing

       at /home/hotpi/src/nixpkgs/pkgs/build-support/appimage/default.nix:50:32:

           49|
           50|   wrapType2 = args@{ name ? "${args.pname}-${args.version}", src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
             |                                ^
           51|     (args // {
(use '--show-trace' to show detailed location information)
```
