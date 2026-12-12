From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: install desktop entries (Rust packages)
Date: Sat, 12 Dec 2026 21:13:57 +0000
Message-ID: <601434.rc4900661289@nixpkgs.nixlore.dev>
In-Reply-To: <601434.patch.b9b7c282d12c@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev> <601434.patch.b9b7c282d12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434#discussion_r4900661289
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -160,6 +160,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      install -Dm644 config/default.toml \
>        $out/share/voxtype/default-config.toml
>  
> +    install -Dm644 packaging/voxtype-configure.desktop -t $out/share/applications
> +    install -Dm755 packaging/scripts/voxtype-configure-launcher -t $out/bin
> +    wrapProgram $out/bin/voxtype-configure-launcher \
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ libnotify ]}

This does definitely more than adding desktop entries. I am pinging the maintainers @pbek and @DuskyElf. They should decide, if adding the launcher is sensible.
