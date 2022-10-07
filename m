From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Fri, 07 Oct 2022 06:18:26 +0000
Message-ID: <194833.rc989717865@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.9ab916905a5c@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.9ab916905a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r989717865
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -2,53 +2,25 @@
> [...]
>  
>    pythonImportsCheck = [ "sipbuild" ];
>  
> -  # FIXME: Why isn't this detected automatically?
> -  # Needs to be specified in pyproject.toml, e.g.:
> -  # [tool.sip.bindings.MODULE]
> -  # tags = [PLATFORM_TAG]
> -  platform_tag =

This was getting referenced elsewhere, see ofborg eval error:

```
error: attribute 'platform_tag' missing

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/applications/misc/calibre/default.nix:56:94:

           55|       setup/build.py
           56|     sed -i "s/\[tool.sip.bindings.pictureflow\]/[tool.sip.bindings.pictureflow]\ntags = [\"${python3Packages.sip.platform_tag}\"]/g" \
```
