From: "tkellogg" <tkellogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Sat, 08 Jan 2022 15:21:50 +0000
Message-ID: <153803.rc780677942@nixpkgs.nixlore.dev>
In-Reply-To: <153803.rc780399952@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.rc780399952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780677942
X-GitHub-Login: tkellogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dura";
> +  version = "unstable-2022-01-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "tkellogg";
> +    repo = "dura";
> +    rev = "a41863879772650f2538a978ca926357bae674db";

Ah, for that test I went outside the normal behavior and neglected to create the parent directory. Unsuprisingly, Mac works different than NixOS regarding tempdirs.

Try this commit: `845b5f545c162ab65871b5869fa1a90dca4fe3ac`
