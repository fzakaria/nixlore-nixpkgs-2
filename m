From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_pidgin-with-plugins:_fix_evaluation_failure_in_?= =?utf-8?q?use_of_non-existent_'m=E2=80=A6?=
Date: Wed, 10 Nov 2021 09:45:43 +0000
Message-ID: <145321.rc746418006@nixpkgs.nixlore.dev>
In-Reply-To: <145321.patch.d0b603da5153@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev> <145321.patch.d0b603da5153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321#discussion_r746418006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -94,6 +94,6 @@ let unwrapped = stdenv.mkDerivation rec {
>  
>  in if plugins == [] then unwrapped
>      else import ./wrapper.nix {
> -      inherit makeWrapper symlinkJoin plugins;
> +      inherit lib makeWrapper symlinkJoin plugins;

I think we can drop the inherit if we use callPackage.
