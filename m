From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: init at 1.0.4
Date: Sun, 05 Nov 2023 19:08:22 +0000
Message-ID: <257997.rc1382629317@nixpkgs.nixlore.dev>
In-Reply-To: <257997.rc1369034767@nixpkgs.nixlore.dev>
References: <257997@nixpkgs.nixlore.dev> <257997.rc1369034767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257997#discussion_r1382629317
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ pipewire wireplumber ];
> +
> +  meta = with lib; {
> +    description = ''Command that sets "next" PipeWire audio sink as default'';
> +    homepage = "https://github.com/mightyiam/sink-rotate";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mightyiam ];

I've found out that `buildRustPackage` [already sets it up](https://github.com/NixOS/nixpkgs/blob/754ada3a56a6df53a1c7a2941dbba0bc63df040f/pkgs/build-support/rust/build-rust-package/default.nix#L155), so, usually, there's no need to add the meta attribute `platforms` when using `buildRustPackage`.
