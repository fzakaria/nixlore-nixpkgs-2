From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 14:09:26 +0000
Message-ID: <108562.rc554431366@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554431366
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,58 @@
> [...]
> +  in {
> +
> +    inherit callPackage buildOctaveLibrary;
> +
> +    control = callPackage ../development/octave-modules/control { };
> +
> +    io = callPackage ../development/octave-modules/io {
> +      unzip = pkgs.unzip;

```suggestion
      inherit (pkgs) unzip;
```
