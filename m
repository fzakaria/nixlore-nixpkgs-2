From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: fix error when no channel installed
Date: Mon, 30 Jan 2023 13:42:21 +0000
Message-ID: <210864.rc1090641307@nixpkgs.nixlore.dev>
In-Reply-To: <210864.rc1090632941@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev> <210864.rc1090632941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864#discussion_r1090641307
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
> @@ -69,8 +69,14 @@ nixev() {
> [...]
> +nixev2() {
> +    nix eval --raw "$1"
> +}
> +
>  desc_system() {
> -    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system'
> +    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system' 2>/dev/null ||
> +        nixev2 'nixpkgs#stdenv.hostPlatform.system'

What does the nixpkgs do exactly, isn't this just `builtins.currentSystem`?
