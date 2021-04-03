From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzwave: use official version
Date: Sat, 03 Apr 2021 15:44:06 +0000
Message-ID: <118391.rc606678540@nixpkgs.nixlore.dev>
In-Reply-To: <118391.patch.c435971bab51@nixpkgs.nixlore.dev>
References: <118391@nixpkgs.nixlore.dev> <118391.patch.c435971bab51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118391#discussion_r606678540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homeassistant-pyozw/default.nix b/pkgs/development/python-modules/homeassistant-pyozw/default.nix
> @@ -12,4 +12,17 @@ python_openzwave.overridePythonAttrs (oldAttrs: rec {
>  
>    patches = [];
>    meta.homepage = "https://github.com/home-assistant/python-openzwave";
> -})
> +})).override {
> +  openzwave = openzwave.overrideAttrs (oldAttrs: {
> +    version = "2020-03-24";

```suggestion
    version = "unstable-2020-03-24";
```
