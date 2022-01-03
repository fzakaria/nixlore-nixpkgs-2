From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuhi: init at 0.5
Date: Mon, 03 Jan 2022 16:31:06 +0000
Message-ID: <153353.rc777579808@nixpkgs.nixlore.dev>
In-Reply-To: <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
References: <153353@nixpkgs.nixlore.dev> <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153353#discussion_r777579808
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuhi/default.nix b/pkgs/applications/misc/tuhi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  strictDeps = false;
> +  format = "other";
> +  preConfigure = ''
> +    substituteInPlace meson_install.sh \
> +      --replace "/usr/bin/env sh" "sh"
> +  '';
> +  postFixup = ''
> +  wrapPythonProgramsIn $out/libexec "$out $pythonPath"

```suggestion
    wrapPythonProgramsIn $out/libexec "$out $pythonPath"
```
