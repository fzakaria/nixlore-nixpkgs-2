From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 19 Jan 2022 01:19:58 +0000
Message-ID: <152936.rc787276584@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc785528702@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc785528702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r787276584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,91 +1,30 @@
> [...]
> +    branchName = branch;
> +    branchDesc = "A Nintendo 3DS Emulator, this branch contains additional features still under review";
> +    src = fetchFromGitHub {
> +      owner = "citra-emu";
> +      repo = pname;
> +      rev = "${branch}-${version}";
> +      sha256 = "btHcctjeoibg6lbAv8LZ9h/vjJnzeWCgiYosnNUJkUs=";
> +      fetchSubmodules = true;

zstd is currently statically linked, I can replace the zstd sources from Nix or we can try to patch the build system but I'm not a cmake expert.

libressl is forked as you mentioned, but also built with `HAVE_INET_NTOP` - not sure what this means but the derivation in nixpkgs is not built with this option.
