From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage/fetchNuGet: use `pname` instead of `name` and `baseName`
Date: Tue, 07 Dec 2021 19:31:10 +0000
Message-ID: <145090.rc764301864@nixpkgs.nixlore.dev>
In-Reply-To: <145090@nixpkgs.nixlore.dev>
References: <145090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145090#discussion_r764301864
X-GitHub-Login: SuperSandro2000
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

Can we use the top level function here, too?
