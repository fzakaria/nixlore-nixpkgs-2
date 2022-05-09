From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Mon, 09 May 2022 13:48:22 +0000
Message-ID: <153590.rc868035391@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r868035391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
> @@ -0,0 +1,46 @@
> +{ lib, thunderbird, sequoia-octopus-librnp }:
> +let
> +  originalPackage = thunderbird;
> +
> +  # We use `overrideAttrs` instead of defining a new `mkDerivation` to keep
> +  # the original package's `output`, `passthru`, and so on.
> +  thunderbird-sequoia = originalPackage.overrideAttrs (old: rec {

```suggestion
# We use `overrideAttrs` instead of defining a new `mkDerivation` to keep
# the original package's `output`, `passthru`, and so on.
thunderbird.overrideAttrs (old: rec {
```
