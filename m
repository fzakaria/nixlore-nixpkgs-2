From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:55:29 +0000
Message-ID: <178052.rc905715847@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905715847
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/update.sh b/pkgs/servers/polaris/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +
> +# fetch and patch Cargo.lock
> +
> +# we can't patch it in the derivation, as due to
> +# rustPlatform.buildRustPackage using it to fetch
> +# dependencies before applying patches
> +
> +sed $store_src/Cargo.lock -z -e 's/\[\[package\]\]\nname = "polaris"\nversion = "0.0.0"/[[package]]\nname = "polaris"\nversion = "'"$currentVersion"'"/g' > Cargo.lock

Ah this is why you needed to vendor the cargo.lock

I'm not sure it's worth it just to make it report its version correctly.

Additionally they seem to provide a source distribution [(Polaris_0.13.5.tar.gz)](https://github.com/agersant/polaris/releases/download/0.13.5/Polaris_0.13.5.tar.gz) which includes the version number inside the lock file (and a prebuilt web interface which would allow you to drop building it here)
