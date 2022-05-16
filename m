From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpmmanager: fix build, switch to Qt5
Date: Mon, 16 May 2022 12:24:03 +0000
Message-ID: <172833.rc873660891@nixpkgs.nixlore.dev>
In-Reply-To: <172833.rc873588104@nixpkgs.nixlore.dev>
References: <172833@nixpkgs.nixlore.dev> <172833.rc873588104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172833#discussion_r873660891
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
> @@ -8,12 +8,24 @@ stdenv.mkDerivation rec {
>      owner = "Rohde-Schwarz";
>      repo = "TPMManager";
>      rev = "v${version}";
> -    sha256 = "sha256-JKYG+I/tZ+0NDmHcIgKV6eGrjbPvPQKPo0sE/zBlLY4=";
> +    sha256 = "sha256-UZYn4ssbvLpdB0DssT7MXqQZCu1KkLf/Bsb45Rvgm+E=";

The old hash was probably wrong. The build failed and the hash needed updating to fix this.
The hash was last touched (simply converted to base64) when this was converted to ffGH: https://github.com/NixOS/nixpkgs/commit/3a1e015627474c8f1da6a5c83577cd3e293a7475
But the GitHub-URL also changed.

```
$ nix hash to-base64 "sha256:24a606f88fed67ed0d0e61dc220295e9e1ab8db3ef3d028fa34b04ff30652d8e"
JKYG+I/tZ+0NDmHcIgKV6eGrjbPvPQKPo0sE/zBlLY4=
```

ping @Stunkymonkey
