From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Tue, 20 Jul 2021 22:08:12 +0000
Message-ID: <130625.rc673525908@nixpkgs.nixlore.dev>
In-Reply-To: <130625.patch.42c677174442@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.patch.42c677174442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r673525908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -38,6 +38,9 @@ buildPythonApplication (common // rec {
>      setproctitle
>    ];
>  
> +  patchPhase = ''
> +    substituteInPlace openrazer_daemon/daemon.py --replace "plugdev" "openrazer"
> +  '';
>    postBuild = ''

```suggestion
  postPatch = ''
    substituteInPlace openrazer_daemon/daemon.py \
      --replace "plugdev" "openrazer"
  '';

  postBuild = ''
```
