From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: init at 0.22.0
Date: Sun, 03 Sep 2023 18:04:54 +0000
Message-ID: <201885.rc1314296466@nixpkgs.nixlore.dev>
In-Reply-To: <201885.patch.5cbd1e9970fb@nixpkgs.nixlore.dev>
References: <201885@nixpkgs.nixlore.dev> <201885.patch.5cbd1e9970fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201885#discussion_r1314296466
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lemminx/default.nix b/pkgs/development/tools/lemminx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  unpackPhase = ''
> +    unzip $src
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

can you add `runHook preInstall` and `runHook postInstall` respectively?
