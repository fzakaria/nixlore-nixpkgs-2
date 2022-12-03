From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Sat, 03 Dec 2022 09:34:20 +0000
Message-ID: <203487.rc1038755347@nixpkgs.nixlore.dev>
In-Reply-To: <203487.rc1036998818@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.rc1036998818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1038755347
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    x64-osx_hash = "sha256-zLwfAOXIjr3YCs7aVdC1spBhEkPld0ndBPueOTSgkN0=";
> +  }."${arch}-${os}_hash";
> +in stdenv.mkDerivation rec {
> +  pname = "readarr";
> +  version = "0.1.1.1320";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Readarr/Readarr/releases/download/v${version}/Readarr.develop.${version}.${os}-core-${arch}.tar.gz";

I have tried to build it from source yesterday, but I was not able to do so. I had to write my own `fetch-deps` script as the default one does not care about the `NuGet.config` of the repository and was theon unable to generate the correct deps.nix

Afterwards I was still hit by a lot of errors related to wildcards in version name not being compatible with `Determinism` as I don't know anything about dotnet I gave up there.

@SuperSandro2000 I propose that we go forward with installing from the archive and we could have a second PR trying torefactor all the *arr modules to be built from source and correct the various things that you pointed at in this PR. I would not mind helping @purcell on this he he has more experience than me on dotnet.
