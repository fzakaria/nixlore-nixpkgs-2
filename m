From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: install terminfo to separate output
Date: Wed, 02 Jun 2021 18:28:08 +0000
Message-ID: <125397.rc644219666@nixpkgs.nixlore.dev>
In-Reply-To: <125397.patch.480cf635f1e0@nixpkgs.nixlore.dev>
References: <125397@nixpkgs.nixlore.dev> <125397.patch.480cf635f1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125397#discussion_r644219666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
> @@ -146,6 +146,14 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "out" "terminfo" ];
> +
> +  # have terminfo in own output, so it can be installed independently on servers
> +  postInstall = ''
> +    mkdir -p "$terminfo/share"
> +    mv "$out/share/terminfo" "$terminfo/share/"
> +  '';
> +

```
  postInstall = ''
    mkdir -p $terminfo/share
    mv $out/share/terminfo $terminfo/share/terminfo

    mkdir -p $out/nix-support
    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
  '';
```

https://github.com/NixOS/nixpkgs/blob/7cb549910c93a0b3e9269f065e778200b4068df5/pkgs/applications/terminal-emulators/alacritty/default.nix#L124-L125
https://github.com/NixOS/nixpkgs/blob/531a57c5102cbe47e1bbe9cb444178bf52c09cc6/pkgs/applications/terminal-emulators/kitty/default.nix#L131-L132
https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/terminal-emulators/termite/default.nix#L66-L67
https://github.com/NixOS/nixpkgs/pull/7999
