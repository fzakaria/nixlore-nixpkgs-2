From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prs: init at 0.2.2
Date: Thu, 04 Mar 2021 12:09:13 +0000
Message-ID: <114561.rc587417174@nixpkgs.nixlore.dev>
In-Reply-To: <114561.rc584121040@nixpkgs.nixlore.dev>
References: <114561@nixpkgs.nixlore.dev> <114561.rc584121040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114561#discussion_r587417174
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/prs/default.nix b/pkgs/tools/security/prs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "prs";
> +    rev = "v${version}";
> +    sha256 = "0nicvcc94ks7mvbjjf0iyym952v5c1wifwjfh7bq5rf7kswj3j0p";
> +  };
> +
> +  cargoSha256 = "1rrlzy55yvfidica0v36rhn5yigc7aj3fc18dmmsv203v91n6c25";
> +
> +  #cargoBuildFlags = [ "--features" "backend-gpgme" ];

This is an annoying property of Cargo workspaces. You'd need to build in the individual directories that have this feature. Since using `backend-gpgme` and `backend-gnupg-bin` together leads to unreachable code (and perhaps other problems), you also have to disable the default features and then list all the other features besides `backend-gpgme`.

I think in this case it would be easier to do a `substituteInPlace` on `cli/Cargo.toml` and `gtk3/Cargo.toml` and replace `"backend-gnupg-bin"` by `"backend-gpgme"` to change the default features.
