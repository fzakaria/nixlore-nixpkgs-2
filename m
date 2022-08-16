From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_blackfire:_2.8.1_=E2=86=92_2.10.0?=
Date: Tue, 16 Aug 2022 13:42:32 +0000
Message-ID: <186922.rc946795429@nixpkgs.nixlore.dev>
In-Reply-To: <186922.rc946765604@nixpkgs.nixlore.dev>
References: <186922@nixpkgs.nixlore.dev> <186922.rc946765604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186922#discussion_r946795429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -8,37 +8,11 @@
> [...]
> -in
>  stdenv.mkDerivation rec {
>    pname = "blackfire";
> -  inherit version;
> +  version = "2.10.0";
>  
> -  src = sources.${stdenv.hostPlatform.system};
> +  src = passthru.sources.${stdenv.hostPlatform.system};

It will fail implicitly and suggest a different system:

```ShellSession
$ nix-build -A blackfire --system aarch64-darwind
error: attribute 'aarch64-darwind' missing

       at /home/jtojnar/Projects/nixpkgs/pkgs/development/tools/misc/blackfire/default.nix:15:9:

           14|
           15|   src = passthru.sources.${stdenv.hostPlatform.system};
             |         ^
           16|
       Did you mean aarch64-darwin?

```
