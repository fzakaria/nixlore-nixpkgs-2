From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Fri, 22 Apr 2022 11:37:33 +0000
Message-ID: <169682.rc856144802@nixpkgs.nixlore.dev>
In-Reply-To: <169682.rc855954572@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.rc855954572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r856144802
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, libusb, buildGo117Module, fetchFromGitHub, pkg-config }:
> +
> +buildGo117Module rec {

I'm not sure the reasons for the preference between pinning buildGoModules in the package default.nix vs pinning in all-packages.nix. Typically it seems to be pinned in all-packages.nix
At the least you'll want to add a comment explaining why it's pinned

It probably makes sense in this case to pin to 1.17 but go is pretty good at building older go with the newer releases.
What will be your plan for if it fails to build once 1.17 is gone? Patch the package or remove it?


As a note I made a PR that should fix the inconsistent vendoring and updating some packages so that might extend it's life a bit if it gets merged
