From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpnbump: init at 1.70-dev
Date: Sun, 10 Jan 2021 20:36:40 +0000
Message-ID: <108961.rc554619414@nixpkgs.nixlore.dev>
In-Reply-To: <108961.patch.f33ae65fe1ff@nixpkgs.nixlore.dev>
References: <108961@nixpkgs.nixlore.dev> <108961.patch.f33ae65fe1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108961#discussion_r554619414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jumpnbump/default.nix b/pkgs/games/jumpnbump/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sed -ie 's+Exec=jumpnbump+Exec=jumpnbump-menu+' $out/share/applications/jumpnbump.desktop
> +  '';
> +
> +  pythonPath = with python3Packages; [ pygobject3 pillow ];
> +  preFixup = ''
> +    buildPythonPath "$out $pythonPath"
> +  '';
> +  postFixup = "wrapPythonPrograms";

```suggestion
  postFixup = ''
    wrapPythonPrograms
  '';
```
