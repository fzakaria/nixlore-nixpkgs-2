From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Wed, 06 Nov 2024 12:39:36 +0000
Message-ID: <237540.rc1830953446@nixpkgs.nixlore.dev>
In-Reply-To: <237540@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1830953446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  makeFlags = [ "JAVA_DIR=${java}" ];
> +  preBuild = ''
> +    cd prism
> +  '';
> +
> +  installPhase = ''
> +    mkdir --parents $out

```suggestion
    runHook preInstall
    mkdir --parents $out
```
