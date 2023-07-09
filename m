From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Sun, 09 Jul 2023 07:44:45 +0000
Message-ID: <241458.rc1257431728@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1257431728
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -1,39 +1,74 @@
> [...]
>  }:
>  
>  let
>    python = python3.override {
>      packageOverrides = self: super: {
>        poetry = self.callPackage ./unwrapped.nix { };
>  
> +      filelock = super.filelock.overridePythonAttrs (old: rec {

Would not be needed with https://github.com/NixOS/nixpkgs/pull/242402
