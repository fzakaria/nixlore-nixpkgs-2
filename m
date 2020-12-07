From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.4 -> 0.5
Date: Mon, 07 Dec 2020 18:38:55 +0000
Message-ID: <106264.rc537737613@nixpkgs.nixlore.dev>
In-Reply-To: <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev> <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264#discussion_r537737613
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -1,35 +1,25 @@
> [...]
>      mkdir -p $out/bin
> -    cp OpenRGB $out/bin
> -  '';
> +    cp openrgb $out/bin
>  
> -  doInstallCheck = true;
> -  installCheckPhase = ''
> -    $out/bin/OpenRGB --help > /dev/null

Instead of removing the installCheckPhase, I would prefer to just set HOME:
```
  HOME=$TMPDIR $out/bin/OpenRGB --help > /dev/null
```
