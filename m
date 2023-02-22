From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 01:43:15 +0000
Message-ID: <217402.rc1113740296@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113733242@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113733242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113740296
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-Q2WWXekUL/OOr/OBqJOZbAHaWURbP+coBVp206uPSNY=";
> +  };
> +  buildInputs = [ libwnck gtk3 libnotify ];
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
> +  propagatedBuildInputs = [ pycairo requests pygobject3 ];
> +  preBuild = ''
> +    sed '52,58!d' ${pname}
> +    sed -i '51 a\    return ${version}' ${pname}

I mentioned what these do in change description.

> In `preBuild`, I'm replacing the contents of the `get_version` function with the version number, because otherwise xborders requires a version.txt file to be next to the executable to fetch the version number from.

Basically, the author does this really weird thing where the version number is stored in [version.txt](https://github.com/deter0/xborder/blob/d840ed649e92b7ad399cdb1a30aeca7d09f2c08f/version.txt#L1) and then is fetched in the [`get_version` method](https://github.com/deter0/xborder/blob/d840ed649e92b7ad399cdb1a30aeca7d09f2c08f/xborders#L51-L58). version.txt has to be next to the executable Python file, which is problematic since I don't think it'd be a good idea to have a data file in the `$out/bin` folder. It might also cause issues with the wrapping, I'm not sure.

All these lines do is replace the contents of `get_version` with a single return, removing the dependency of version.txt:

```PY
def get_version():
    return 3.4
```
