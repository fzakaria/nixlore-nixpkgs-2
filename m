From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:22:12 +0000
Message-ID: <194345.rc986743956@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986743956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +    . .attrs.sh
> +
> +    export out=''${outputs[out]}
> +
> +    mkdir $out
> +    mkdir $out/nar
> +
> +    python <<EOF

Couldn't this python script be put in a separate `.py` file in the same directory as `default.nix`, rather than being a here-doc inside of a multiline string?
