From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 22 Oct 2020 22:56:44 +0000
Message-ID: <90430.rc510503316@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r510503316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,26 +16,51 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "/bin/true" "true" \
> +      --replace "gettext" "${gettext}/bin/gettext"
> +    substituteInPlace $sourceRoot/usr/bin/byobu-export.in \
> +      --replace "gettext" "${gettext}/bin/gettext"
> +  '';
> +
> +  postInstall = ''
> +    # Override the symlinks otherwise they fuck with the wrapping

```suggestion
    # Override the symlinks otherwise they mess with the wrapping
```
