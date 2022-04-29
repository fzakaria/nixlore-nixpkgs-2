From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keep-presence: init at 1.0.5
Date: Fri, 29 Apr 2022 15:45:56 +0000
Message-ID: <163469.rc861929537@nixpkgs.nixlore.dev>
In-Reply-To: <163469.patch.f8599664f0d9@nixpkgs.nixlore.dev>
References: <163469@nixpkgs.nixlore.dev> <163469.patch.f8599664f0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163469#discussion_r861929537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/keep-presence/default.nix b/pkgs/tools/misc/keep-presence/default.nix
> @@ -0,0 +1,47 @@
> +{ nixpkgs ? import <nixpkgs> {}, pythonPkgs ? nixpkgs.pkgs.python3Packages }:

Nixpkgs is never imported from within nixpkgs, just make this file a function that takes its inputs as arguments and `callPackage` will do the rest.
