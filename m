From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-blob-emoji-bin: 14.0.1 -> 15.0
Date: Sat, 27 May 2023 19:51:23 +0000
Message-ID: <224082.rc1208113488@nixpkgs.nixlore.dev>
In-Reply-To: <224082.patch.6c78e60cf26d@nixpkgs.nixlore.dev>
References: <224082@nixpkgs.nixlore.dev> <224082.patch.6c78e60cf26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224082#discussion_r1208113488
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -228,14 +228,14 @@ rec {
> [...]
>      in
>      stdenvNoCC.mkDerivation {
>        inherit pname version;
>  
>        src = fetchurl {
>          url = "https://github.com/C1710/blobmoji/releases/download/v${version}/Blobmoji.ttf";
> -        hash = "sha256-w9s7uF6E6nomdDmeKB4ATcGB/5A4sTwDvwHT3YGXz8g=";
> +        sha256 = "sha256-n5yVk2w9x7UVrMe0Ho6nwu1Z9E/ktjo1UHdHKStoJWc=";

It looks like the hash for this isnt right (has it changed since this PR was opened?). Was about to open a PR when I saw this, and my hash was different.
Repro:
```
$ nix-prefetch-url --type sha256  https://github.com/C1710/blobmoji/releases/download/v15.0/Blobmoji.ttf
path is '/nix/store/ljcxi6pzqdv71x1r7zpqkavsv23raiy3-Blobmoji.ttf'
1ybqxd3nkx2ychya5jw6k2yvaw17achj4kapxwsrpfina1kxdhyw
$ nix hash to-sri sha256:1ybqxd3nkx2ychya5jw6k2yvaw17achj4kapxwsrpfina1kxdhyw
sha256-3MPWZ1A2ups171dNIiFTJ3C1vZiGy6I8ZF70aUfrePk=
```

```suggestion
        sha256 = "sha256-3MPWZ1A2ups171dNIiFTJ3C1vZiGy6I8ZF70aUfrePk=";
```
