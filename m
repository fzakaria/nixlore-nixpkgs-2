From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Sat, 30 Jan 2021 11:52:48 +0000
Message-ID: <111151.rc567236644@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954489@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567236644
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, lib, fetchurl, unzip }:
> +let

since fetchsrc is a function it wouldn't let me just do

```
fetchsrc = sha256: fetchurl {
      url = "https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${suffix}.zip";
      sha256 = sha256."${system}";
    };
```

inside the `mkDerivation`

```
error: --- TypeError ----------------------------------------------------------------------------------------------- nix-build
at: (192:11) in file: /home/user/projects/personal/nixpkgs/pkgs/stdenv/generic/make-derivation.nix

   191|         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
   192|           name = "${attrs.pname}-${attrs.version}";
      |           ^
   193|         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {

cannot coerce a function to a string
(use '--show-trace' to show detailed location information)
```

I've added 3 temporary commits with different setups
One with fetchsrc still outside and 2 with it in the `let` of `src`
Let me know which is closest to what you're looking for

[`5a0375b` (#111151)](https://github.com/NixOS/nixpkgs/pull/111151/commits/5a0375bb66ad4ebfcd99f775df7e5071770a99a6)
[`f997c92` (#111151)](https://github.com/NixOS/nixpkgs/pull/111151/commits/f997c9210c04df2cb918d6ca57cc86b9d06eb93a)
[`0c7e521` (#111151)](https://github.com/NixOS/nixpkgs/pull/111151/commits/0c7e52171166177b1a2d15392285106a33052a97)
