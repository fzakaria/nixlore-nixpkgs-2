From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: init at 1.7
Date: Thu, 14 Jul 2022 12:31:36 +0000
Message-ID: <181470.rc921101154@nixpkgs.nixlore.dev>
In-Reply-To: <181470.patch.ffe4e6d924a5@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev> <181470.patch.ffe4e6d924a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470#discussion_r921101154
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/seer/default.nix b/pkgs/development/tools/misc/seer/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    strip build/seer
> +    install build/seer $out/bin/
> +  '';
> +
> +  dontWrapQtApps = true;

```suggestion
  sourceRoot = "source/src";

  nativeBuildInputs = [ cmake wrapQtAppsHook ];
  buildInputs = [ qtbase qtcharts ];
```
