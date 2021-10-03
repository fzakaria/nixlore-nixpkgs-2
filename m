From: "almostnobody" <almostnobody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 16:26:54 +0000
Message-ID: <140386.rc720852542@nixpkgs.nixlore.dev>
In-Reply-To: <140386.rc720848020@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.rc720848020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720852542
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  patchPhase = ''
> +    rm Makefile
> +  '';
> +
> +  buildPHase = ":";
> +
> +  installPhase = ''

i'm probably dealing with sources in zip file wrong, kodi addon general installPhase tries to cd into the sources(the zip file instead of unpacked dir)
i could probably set correct $src/$sourceDir in preInstallPhase or something
Which way is a better one?

```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
/nix/store/r28nip42zvcr35lsndbgafqa9w4d91n0-stdenv-linux/setup: line 1347: cd: /nix/store/ncilfz2l1a61v10k9bfa3vb3xjcg6i65-plugin.video.elementum-0.1.83.linux_x64.zip/: Not a directory
```
