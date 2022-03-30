From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joystickwake: autostart
Date: Wed, 30 Mar 2022 01:00:12 +0000
Message-ID: <166271.rc838023250@nixpkgs.nixlore.dev>
In-Reply-To: <166271.patch.aeef08c9f996@nixpkgs.nixlore.dev>
References: <166271@nixpkgs.nixlore.dev> <166271.patch.aeef08c9f996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166271#discussion_r838023250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/joystickwake/default.nix b/pkgs/tools/games/joystickwake/default.nix
> @@ -12,6 +12,11 @@ python3.pkgs.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3.pkgs; [ pyudev xlib ];
>  
> +  postInstall = ''
> +    # autostart file
> +    cp -r $out/lib/python*/site-packages/etc $out/etc

```suggestion
   ln -s $out/${python3.sitePackages}/etc $out/etc
```
