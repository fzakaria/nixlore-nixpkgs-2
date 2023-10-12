From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reinit typora
Date: Thu, 12 Oct 2023 22:10:18 +0000
Message-ID: <259450.rc1357495081@nixpkgs.nixlore.dev>
In-Reply-To: <259450.patch.9b4f78b7bad2@nixpkgs.nixlore.dev>
References: <259450@nixpkgs.nixlore.dev> <259450.patch.9b4f78b7bad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259450#discussion_r1357495081
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      mkdir -p $out/bin $out/share
> +      mv usr/share $out
> +      ln -s $out/share/typora/Typora $out/bin/Typora
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall
      mkdir -p $out/bin $out/share
      mv usr/share $out
      ln -s $out/share/typora/Typora $out/bin/Typora
      runHook postInstall
    '';
```
