From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.acompressor: Init at 0.35.1
Date: Sun, 09 Apr 2023 16:38:34 +0000
Message-ID: <219348.rc1161311386@nixpkgs.nixlore.dev>
In-Reply-To: <219348.patch.0d8cf8b60a6b@nixpkgs.nixlore.dev>
References: <219348@nixpkgs.nixlore.dev> <219348.patch.0d8cf8b60a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219348#discussion_r1161311386
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/acompressor.nix b/pkgs/applications/video/mpv/scripts/acompressor.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = mpv-unwrapped.version;
> +  src = "${mpv-unwrapped.src.outPath}/TOOLS/lua/acompressor.lua";
> +  dontBuild = true;
> +  dontUnpack = true;
> +  installPhase = ''
> +    install -Dm644 ${src} $out/share/mpv/scripts/acompressor.lua
> +  '';
> +  passthru.scriptName = "acompressor.lua";

```suggestion
stdenvNoCC.mkDerivation rec {
  pname = "mpv-acompressor";
  version = mpv-unwrapped.version;

  src = "${mpv-unwrapped.src.outPath}/TOOLS/lua/acompressor.lua";

  dontBuild = true;
  dontUnpack = true;

  installPhase = ''
    install -Dm644 ${src} $out/share/mpv/scripts/acompressor.lua
  '';

  passthru.scriptName = "acompressor.lua";
```

new lines make it more readable and are meant to reduce conflicts (esp the function arguments/dependencies)
