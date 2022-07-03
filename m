From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: init at unstable-2022-06-27
Date: Sun, 03 Jul 2022 12:19:56 +0000
Message-ID: <179992.rc912478633@nixpkgs.nixlore.dev>
In-Reply-To: <179992.patch.cf19e96438c4@nixpkgs.nixlore.dev>
References: <179992@nixpkgs.nixlore.dev> <179992.patch.cf19e96438c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179992#discussion_r912478633
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, libiconv
> +, xz
> +, perl
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "edgedb";
> +  version = "1.2.0-unstable";

First, I have seen no 1.2.0 release, only a 1.1.2 on https://github.com/edgedb/edgedb-cli/tags

Second, if your intention was using the bleeding master, you should write this as `unstable-<YYYY-MM-DD>`, where the date is from the commit you want to include.

Third, the commit message should have the format

`edgedb: init at <version>`
