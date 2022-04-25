From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ranger: add optional python dependencies
Date: Mon, 25 Apr 2022 23:23:29 +0000
Message-ID: <170328.rc858098357@nixpkgs.nixlore.dev>
In-Reply-To: <170328.patch.bf778936f360@nixpkgs.nixlore.dev>
References: <170328@nixpkgs.nixlore.dev> <170328.patch.bf778936f360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170328#discussion_r858098357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -15,8 +18,14 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  propagatedBuildInputs = [
> +    less
> +    file
> +  ]
> +    ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ]
> +    ++ lib.optionals (neoVimSupport) [ python3Packages.pynvim ]
> +    ++ lib.optionals (improvedEncodingDetection) [ python3Packages.chardet ]
> +    ++ lib.optionals (rightToLeftTextSupport) [ python3Packages.python-bidi ];

```suggestion
  propagatedBuildInputs = [
    less
    file
  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
    ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
    ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
```
