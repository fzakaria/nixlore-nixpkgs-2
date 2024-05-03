From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 03 May 2024 07:13:44 +0000
Message-ID: <216245.c2092440506@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2092440506
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hacker1024 I've tried adding an overlay as per your comment in the dlib issue, but it does not seem to solve the issue. Here's what I've added in my config:
> 
> ```nix
> {self, ...}: {
>   nixpkgs = {
>     config.allowUnfree = true;
> 
>     overlays = [
>       # fix Howdy
>       (final: prev: {
>         dlib = prev.dlib.override {
>           blas = prev.blas.override {
>             openblas = prev.openblas.override {singleThreaded = true;};
>           };
>         };
>       })
>     ];
>   };
> }
> ```
> 
> Do you have the exact overlay that overrides `pythonPackages`?

I wouldn't recommend overriding `dlib` entirely, as the issue is only related to the Python package. That overlay should still work, though, so it's possible that the issue I discovered is not the cause of this one.
