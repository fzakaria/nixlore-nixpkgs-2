From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 01 Mar 2021 19:36:16 +0000
Message-ID: <108354.rc584995230@nixpkgs.nixlore.dev>
In-Reply-To: <108354.rc584754669@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.rc584754669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r584995230
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "valhalla";
> +    repo = "valhalla";
> +    rev = version;
> +    sha256 = "04vxvzy6hnhdvb9lh1p5vqzzi2drv0g4l2gnbdp44glipbzgd4dr";
> +    fetchSubmodules = true;

I'd love to de-vendor things. Unfortunately upstream doesn't really support it in this case. Unlike some projects which include vendored sources for convenience but have the option to use system libraries instead, valhalla just assumes that the sources are there in third_party.

Taking rapidjson as an example, I can see lots of disadvantages to trying to de-vendor it:
* It's a header-only 'library', so there's no spacing-saving from using shared libraries, as there are no shared libraries.
* Future updates to the version of rapidjson in nixpkgs could break our build of valhalla (The valhalla devs will assume that rapidjson is the vendored version, so there won't be any conditional version-compatibility code to handle different versions, and there won't be a nice message saying, "Could not find a suitable version of rapidjson, we need version x.xx", it'll just assume everything's fine until it isn't).
* Valhalla 3.1.0 doesn't appear to build with the current version of rapidjson in nixpkgs
* Added complexity: we can't just put rapidjson in `buildInputs` because valhalla isn't looking for it. We have to manually symlink it into `third_party` in `postPatch` or similar.

The only minor advantage I can think of is:

* If a security vulnerability is discovered in rapidjson, then updating the nixpkgs rapidjson should cause a rebuild of valhalla that fixes it (or breaks valhalla).

libosmium is also a header-only library, so similar considerations apply.
protozero is... you guessed it... also a header only library!

I'm not always a fan of vendored dependencies, but I can understand why they do it. Vendoring gives upstream absolute control of the dependency version. This frees them from the obligation to handle different versions of the dependency, simplifying code (no `#if SOMELIB_VERSION >= 1234` littered throughout), and allowing greater confidence that their code is correct (smaller test space). Building a C++ package which vendors some of its header-only libraries is arguably no worse than packages using buildRustPackage, which vendor _all_ their rust dependencies. The fact that it's done via git submodules rather than cargo is just an implementation detail.
