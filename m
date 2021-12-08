From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage/fetchNuGet: use `pname` instead of `name` and `baseName`
Date: Wed, 08 Dec 2021 00:15:25 +0000
Message-ID: <145090.rc764456408@nixpkgs.nixlore.dev>
In-Reply-To: <145090.rc764301864@nixpkgs.nixlore.dev>
References: <145090@nixpkgs.nixlore.dev> <145090.rc764301864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145090#discussion_r764456408
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wasabibackend/deps.nix b/pkgs/applications/blockchains/wasabibackend/deps.nix
> @@ -1,952 +1,955 @@
> [...]
> -in
> -[
> +  fetchNuGet = { pname, version, sha256 }:
> +    fetchurl {
> +      inherit sha256;
> +      url = "${nugetUrlBase}/${pname}/${version}";
> +    };
> +in [

fine this way?
