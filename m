From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 19:31:18 +0000
Message-ID: <198678.rc1008915135@nixpkgs.nixlore.dev>
In-Reply-To: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev> <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#discussion_r1008915135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      iroh-gateway/src/metrics.rs \
> +      iroh/src/metrics.rs
> +    do
> +      substituteInPlace $file \
> +        --replace 'git_version!()' '"${version}"' \
> +        --replace 'use git_version::git_version;' ""
> +    done
> +  '';

Did you try setting `CARGO_PKG_VERSION = version;`, instead of patching? I think I got it to work with this earlier…
