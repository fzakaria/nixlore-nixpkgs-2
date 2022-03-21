From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Mon, 21 Mar 2022 20:26:48 +0000
Message-ID: <164132.rc831514111@nixpkgs.nixlore.dev>
In-Reply-To: <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev> <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#discussion_r831514111
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipfetch/default.nix b/pkgs/tools/networking/ipfetch/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-PZjFF/K7bvPIjGVoGqaoR8pWE6Di/qJVKFNcIz7G8xE=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ bash ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  postPatch = ''
> +    patchShebangs --host ${pname}

It's probably better to not be so liberal with pname usage. If anyone override the package name (for whatever reason), it would break this derivation. Since the source will generally still use the ipfetch name for folders and build outputs.
