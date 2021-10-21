From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Thu, 21 Oct 2021 00:41:58 +0000
Message-ID: <136214.c948140754@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-948140754
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler 
I tried building 8e1eab9eae4278c9bb1dcae426848a581943db5a from from source as well, by adding an attribute to disable binary cache. Tests succeeded on my machine as well.

My mac is still Catalina, but I don't know if that matters.

my home.nix (unstablePkgs is on 8e1eab9eae4278c9bb1dcae426848a581943db5a)
```nix
{ pkgs, ... }:
let
  sources = import ./nix/sources.nix;
  unstablePkgs = import sources.nixpkgs-unstable { };
in
{
  nixpkgs.overlays = [
    (self: super: {
      awscli2 = unstablePkgs.awscli2.overrideAttrs (oldAttrs: {
        foo = false; # Added an attribute to disable cache for just this package
      });
    })
  ];
}
```
