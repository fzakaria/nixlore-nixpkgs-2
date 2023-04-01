From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 01 Apr 2023 22:42:28 +0000
Message-ID: <224152.rc1155190744@nixpkgs.nixlore.dev>
In-Reply-To: <224152.patch.50424d0bd0c5@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.patch.50424d0bd0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1155190744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -59,11 +60,11 @@ stdenv.mkDerivation rec {
>    ui = buildNpmPackage {
>      inherit src version;
>      pname = "sunshine-ui";
> -    npmDepsHash = "sha256-k8Vfi/57AbGxYFPYSNh8bv4KqHnZjk3BDp8SJQHzuR8=";
> +    npmDepsHash = lib.fileContents ./npm-hash;

Please inline this, it shouldn't be hard with the unique variable
