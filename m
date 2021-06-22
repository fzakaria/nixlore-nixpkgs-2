From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdcm: 3.0.8 -> 3.0.9
Date: Tue, 22 Jun 2021 08:23:09 +0000
Message-ID: <122654.rc655991130@nixpkgs.nixlore.dev>
In-Reply-To: <122654.patch.e11b3b8b9030@nixpkgs.nixlore.dev>
References: <122654@nixpkgs.nixlore.dev> <122654.patch.e11b3b8b9030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122654#discussion_r655991130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -1,40 +1,45 @@
> [...]
> -      darwin.apple_sdk.frameworks.ApplicationServices
> -      darwin.apple_sdk.frameworks.Cocoa
> -    ] ++ lib.optional enablePython [ swig python ];
> -  propagatedBuildInputs = [ ];
> +
> +  buildInputs = lib.optional enableVTK [
> +    vtk
> +  ] ++ lib.optional stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals enableVTK [
    vtk
  ] ++ lib.optionals stdenv.isDarwin [
```
