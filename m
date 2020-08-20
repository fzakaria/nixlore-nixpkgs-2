From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Thu, 20 Aug 2020 21:30:46 +0000
Message-ID: <95870.rc474283837@nixpkgs.nixlore.dev>
In-Reply-To: <95870.rc474256519@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev> <95870.rc474256519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#discussion_r474283837
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -16,21 +16,19 @@
> [...]
>      stdenv.lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
>                                (stdenv.targetPlatform.config + "-")
> -    + basename;
> +    + "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/gdb/${basename}.tar.xz";
> +    url = "mirror://gnu/gdb/${pname}-${version}.tar.xz";

Created #95875 .
