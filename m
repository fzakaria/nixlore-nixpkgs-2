From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 30 Aug 2022 13:22:04 +0000
Message-ID: <180469.rc958474914@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc958340485@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc958340485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r958474914
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,81 @@
> +{ lib, fetchFromGitHub, buildGoModule, installShellFiles, fetchurl }:
> +
> +let
> +  version = "4.36.5";
> +  webUiStatic = fetchurl {

```
mkDerivation (finalAttrs: {
 ui = stuff;
 passthru = { inherit (finalAttrs) ui; }
})
```

enable users to do `pkgs.authelia.overrideAttrs (old: { ui = newUi; }).ui == newUi`
