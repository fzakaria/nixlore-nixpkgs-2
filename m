From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 0.14.1 -> 0.15.0
Date: Mon, 23 Aug 2021 08:54:27 +0000
Message-ID: <135329.rc693786046@nixpkgs.nixlore.dev>
In-Reply-To: <135329.patch.799908d71c4b@nixpkgs.nixlore.dev>
References: <135329@nixpkgs.nixlore.dev> <135329.patch.799908d71c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135329#discussion_r693786046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -7,17 +7,42 @@ let
> [...]
> +  });
> +
> +  # fails linking with yaml-cpp 0.7.x
> +  libyamlcpp' = libyamlcpp.overrideAttrs (oldAttrs: {
> +    src = fetchFromGitHub {
> +      owner = "jbeder";
> +      repo = "yaml-cpp";
> +      rev = "yaml-cpp-0.6.3";

```suggestion
  libyamlcpp' = libyamlcpp.overrideAttrs (oldAttrs: rec {

    version = "0.6.3";

    src = fetchFromGitHub {
      owner = "jbeder";
      repo = "yaml-cpp";
      rev = "yaml-cpp-${version}";
```
