From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: shut up ngettext error on webui start
Date: Thu, 25 Mar 2021 10:22:22 +0000
Message-ID: <115055.rc601317658@nixpkgs.nixlore.dev>
In-Reply-To: <115055.patch.1ce4c7ad9d75@nixpkgs.nixlore.dev>
References: <115055@nixpkgs.nixlore.dev> <115055.patch.1ce4c7ad9d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115055#discussion_r601317658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
> @@ -10,28 +20,60 @@ pythonPackages.buildPythonPackage rec {
> [...]
>    nativeBuildInputs = [ intltool wrapGAppsHook glib ];
>  
>    checkInputs = with pythonPackages; [
> -    pytest /* pytest-twisted */ pytestcov mock
> -    mccabe pylint
> +    pytestCheckHook
> +    pytest-twisted
> +    pytestcov

```suggestion
    pytest-cov
```
