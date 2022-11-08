From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itd: init at 0.0.9
Date: Tue, 08 Nov 2022 17:48:04 +0000
Message-ID: <200093.rc1016945238@nixpkgs.nixlore.dev>
In-Reply-To: <200093.patch.3997f3c3e5aa@nixpkgs.nixlore.dev>
References: <200093@nixpkgs.nixlore.dev> <200093.patch.3997f3c3e5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200093#discussion_r1016945238
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/itd/default.nix b/pkgs/applications/misc/itd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    echo r${version} > version.txt
> +  '';
> +
> +  subPackages = [
> +    "."
> +    "cmd/itctl"
> +  ];
> +

```suggestion

  postInstall = ''
    install -Dm644 itd.toml $out/etc/itd.toml
  '';

```
Just a suggestion, this would let users copy the default config file to ~/.config/itd.toml.
