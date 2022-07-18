From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Mon, 18 Jul 2022 10:19:09 +0000
Message-ID: <181819.rc923185798@nixpkgs.nixlore.dev>
In-Reply-To: <181819.patch.b307f3c3772c@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev> <181819.patch.b307f3c3772c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#discussion_r923185798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -17,16 +17,26 @@ let
> [...]
>    }).run;
> +  # require libadwaita >= 1.2 see https://github.com/bottlesdevs/Bottles/wiki/Packaging
> +  libadwaita-git = libadwaita.overrideAttrs (oldAttrs: {
> +    src = fetchFromGitLab {
> +      domain = "gitlab.gnome.org";
> +      owner = "GNOME";
> +      repo = "libadwaita";
> +      rev = "1.2.alpha";

```suggestion
  libadwaita-git = libadwaita.overrideAttrs (oldAttrs: rec {
    version = "1.2.alpha";
    src = fetchFromGitLab {
      domain = "gitlab.gnome.org";
      owner = "GNOME";
      repo = "libadwaita";
      rev = version;
```
