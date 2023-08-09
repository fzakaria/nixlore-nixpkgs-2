From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytone-emu: init at unstable-2023-06-15
Date: Wed, 09 Aug 2023 09:34:26 +0000
Message-ID: <237890.rc1288217777@nixpkgs.nixlore.dev>
In-Reply-To: <237890.patch.33bf1c9273e1@nixpkgs.nixlore.dev>
References: <237890@nixpkgs.nixlore.dev> <237890.patch.33bf1c9273e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237890#discussion_r1288217777
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/anytone-emu/default.nix b/pkgs/applications/radio/anytone-emu/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation

```suggestion
```
I think this application only works on Linux.
It calls a Linux-specific function internally.
https://docs.rs/nix/latest/nix/pty/fn.ptsname_r.html
