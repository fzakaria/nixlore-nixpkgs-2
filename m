From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Sun, 29 May 2022 09:21:17 +0000
Message-ID: <174811.rc884239557@nixpkgs.nixlore.dev>
In-Reply-To: <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev> <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#discussion_r884239557
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-cli/default.nix b/pkgs/tools/security/spectre-cli/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  preConfigure = ''
> +   echo "unstable-2021-02-05" > VERSION
> +
> +    # The default buildPhase wants to create a ´build´ dir so we rename the build script to stop conflicts.
> +    mv build build.sh
> +  '';
> +  doCheck = true;

```suggestion
  doCheck = !(stdenv.isLinux && stdenv.isAarch64);
```
Some tests are "expected" to fail on ARM64: https://gitlab.com/spectre.app/cli/-/issues/27#note_962950844
