From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwz: init at 0.14
Date: Sun, 29 Aug 2021 09:28:56 +0000
Message-ID: <136078.rc697985830@nixpkgs.nixlore.dev>
In-Reply-To: <136078.patch.e71c3606386e@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev> <136078.patch.e71c3606386e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078#discussion_r697985830
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp dwz "$out/bin"
> +
> +    runHook postInstall
> +  '';


```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" ];
```
