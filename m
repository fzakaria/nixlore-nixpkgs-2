From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsctools: use the local smartcard list
Date: Tue, 24 Nov 2020 02:09:54 +0000
Message-ID: <97440.rc529136976@nixpkgs.nixlore.dev>
In-Reply-To: <97440.patch.26f149a3d9e2@nixpkgs.nixlore.dev>
References: <97440@nixpkgs.nixlore.dev> <97440.patch.26f149a3d9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97440#discussion_r529136976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -34,9 +44,15 @@ stdenv.mkDerivation rec {
> [...]
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig perl ];
> +
> +  buildInputs = [
> +    python3
> +  ]
> +  ++ stdenv.lib.optionals stdenv.isLinux [ dbus polkit systemd ]

```suggestion
  ] ++ stdenv.lib.optionals stdenv.isLinux [ dbus polkit systemd ]
```
