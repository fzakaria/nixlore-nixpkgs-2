From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Tue, 29 Mar 2022 20:24:57 +0000
Message-ID: <164132.rc837879787@nixpkgs.nixlore.dev>
In-Reply-To: <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev> <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#discussion_r837879787
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipfetch/default.nix b/pkgs/tools/networking/ipfetch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ bash wget ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  patchPhase = ''
> +    patchShebangs --host ipfetch
> +    # Not only does `/usr` have to be replaced but also `/flags` needs to be added because with Nix the script is broken without this. The `/flags` is somehow not needed if you install via the install script in the source repository.

This is related to the way the installPhase is written, nothing specifically related to the package.
