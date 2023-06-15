From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Thu, 15 Jun 2023 18:28:25 +0000
Message-ID: <237664.rc1231398034@nixpkgs.nixlore.dev>
In-Reply-To: <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev> <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#discussion_r1231398034
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    xorg.libxcb
> +  ] ++ lib.optional withWayland [
> +    wayland
> +  ];
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "rio";
> +  version = "0.0.6.1+2023-06-13";

`+` is forbidden since the plan9port incident

```suggestion
   version = "0.0.6.1-unstable-2023-06-13";
```
