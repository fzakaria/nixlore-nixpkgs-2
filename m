From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: file to propagatedBuildInput
Date: Tue, 29 Jun 2021 15:37:46 +0000
Message-ID: <128474.rc660739890@nixpkgs.nixlore.dev>
In-Reply-To: <128474.rc660326940@nixpkgs.nixlore.dev>
References: <128474@nixpkgs.nixlore.dev> <128474.rc660326940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128474#discussion_r660739890
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
> @@ -18,7 +18,8 @@ buildPerlPackage rec {
>    doCheck = false;
>  
>    nativeBuildInputs = lib.optionals stdenv.isDarwin [ shortenPerlShebang ];
> -  buildInputs = [ ArchiveZip ArchiveCpio file ];
> +  buildInputs = [ ArchiveZip ArchiveCpio ];
> +  propagatedBuildInputs = [file];

```suggestion
  propagatedNativeBuildInputs = [ file ];
```
Needs to be ran on host machine during the build.
