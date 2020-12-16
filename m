From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Wed, 16 Dec 2020 14:32:08 +0000
Message-ID: <107013.rc544344541@nixpkgs.nixlore.dev>
In-Reply-To: <107013.rc544177733@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.rc544177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r544344541
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darwin-stubs/default.nix b/pkgs/os-specific/darwin/darwin-stubs/default.nix
> @@ -1,20 +1,18 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "NixOS";
> -    repo = "darwin-stubs";
> -    rev = "80b3d4a57d3454c975eefd984c804dbd76f04ef2";
> -    sha256 = "0sslg4rmskms8ixixv1gvnrvvvmn723vbfjj6mcn24fj2ncg38y7";
> +  src = fetchurl {
> +    url = "https://s3.ap-northeast-1.amazonaws.com/nix-misc.cons.org.nz/stubs-10.12-4ea7110d947803a4a2dec334a630587fe049a7b5.tar.gz";

Not really. Something tied to the release versions would be nice but we can't make a direct mapping since other things can change so that doesn't seem like a great idea. Just semver or something date based probably makes the most sense.
