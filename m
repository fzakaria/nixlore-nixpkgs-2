From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Thu, 28 May 2020 08:20:38 +0000
Message-ID: <89084.rc431662924@nixpkgs.nixlore.dev>
In-Reply-To: <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431662924
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchFromGitHub, requireFile, unzip, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  name = "airwindows-${version}";
> +  version = "2020-05-25";

If you package something based on a commit instead of a release, you need to add `unstable` to the name.

Whether to put it in `pname` or `version` has been discussed in https://github.com/NixOS/nixpkgs/pull/88023 with no consensus, but I think putting it here should for now be better than omitting it completely.
```suggestion
  version = "unstable-2020-05-25";
```
