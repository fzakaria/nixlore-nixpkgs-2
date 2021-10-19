From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 12:06:35 +0000
Message-ID: <142155.rc731793573@nixpkgs.nixlore.dev>
In-Reply-To: <142155.rc731788361@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.rc731788361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731793573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs/update.sh b/pkgs/applications/blockchains/electrs/update.sh
> @@ -0,0 +1,39 @@
> [...]
> +echo "Fetching romanz's key"
> +gpg --keyserver hkps://keys.openpgp.org --recv-keys 15c8c3574ae4f1e25f3f35c587cae5fa46917cbb 2> /dev/null
> +echo
> +echo "Verifying commit"
> +git -C $repo verify-tag v${version}
> +
> +rm -rf $repo/.git
> +hash=$(nix hash path $repo)

I don't mind that sri hashes are used. I use them myself everywhere but the nix hash command is only available when activated via experimental-features. I am not sure if that is the case on r-ryantm.
