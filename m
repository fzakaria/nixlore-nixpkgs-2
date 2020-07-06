From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 06 Jul 2020 09:57:25 +0000
Message-ID: <91552.rc450114445@nixpkgs.nixlore.dev>
In-Reply-To: <91552.r442927644@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.r442927644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r450114445
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itmdump/default.nix b/pkgs/development/tools/misc/itmdump/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  version = "0.3.1";
> +  pname = "itm";
> +
> +  src = fetchFromGitHub {
> +    owner = "rust-embedded";
> +    repo = "itm";

It seems that `itmdump` was removed from that repository and has moved to:

https://github.com/japaric/itm-tools

So this derivation should probably use that instead (there are no releases yet, so the version could be date-based). The attribute name and derivation directory could then be renamed to `itm-tools`.
