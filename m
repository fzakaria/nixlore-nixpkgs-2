From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] variety: fixed GLib-GIO-ERROR error
Date: Fri, 04 Jun 2021 15:04:47 +0000
Message-ID: <125660.rc645644923@nixpkgs.nixlore.dev>
In-Reply-To: <125660.patch.cf69e3dc605b@nixpkgs.nixlore.dev>
References: <125660@nixpkgs.nixlore.dev> <125660.patch.cf69e3dc605b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125660#discussion_r645644923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/variety/default.nix b/pkgs/applications/misc/variety/default.nix
> @@ -27,10 +28,12 @@ buildPythonApplication rec {
> [...]
>    nativeBuildInputs = [ intltool wrapGAppsHook ];
>  
> -  buildInputs = [ distutils_extra ];
> +  buildInputs = [ makeWrapper distutils_extra ];
>  
>    doCheck = false;
>  
> +  postInstall = "wrapProgram $out/bin/variety --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/";

```suggestion
  postInstall = ''
    wrapProgram $out/bin/variety --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/
  '';
```
