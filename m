From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 01:30:40 +0000
Message-ID: <194345.rc987456100@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986743956@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986743956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r987456100
X-GitHub-Login: thomasjm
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

Certainly, but that would end up creating an extra store path to hold the Python file, right? I usually try to avoid creating extraneous store paths.
