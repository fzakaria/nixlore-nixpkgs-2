From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Tue, 29 Aug 2023 07:39:30 +0000
Message-ID: <241992.rc1308352884@nixpkgs.nixlore.dev>
In-Reply-To: <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev> <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#discussion_r1308352884
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, fetchurl, mkDerivation, appimageTools, libsecret, makeWrapper }:
> +let
> +  pname = "beeper";
> +  version = "3.62.20";
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://download.todesktop.com/2003241lzgn20jd/${name}.AppImage";

Please avoid using this.

This creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21

```suggestion
    url = "https://download.todesktop.com/2003241lzgn20jd/beeper-${version}.AppImage";
```
