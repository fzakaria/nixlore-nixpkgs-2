From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Thu, 01 Oct 2020 10:24:17 +0000
Message-ID: <99043.rc498140228@nixpkgs.nixlore.dev>
In-Reply-To: <99043.patch.54de740a87a3@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.patch.54de740a87a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r498140228
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18419,8 +18419,8 @@ let
> [...]
>      version = "6.3.0";
> -    src = assert version == pkgs.libvirt.version; fetchgit {
> -      url = "git://libvirt.org/libvirt-perl.git";
> +    src = fetchgit {
> +      url = "https://gitlab.com/libvirt/libvirt-perl.git";
>        rev = "v${version}";
>        sha256 = "0m75g0kf2dmllx5c1wxzszm1zakiqjighcsjbgq66674pvqf5mk7";
>      };

Sorry, looking at it a bit closer, 6.3.0 is available on CPAN so it would probably be better to get the source from there.

```suggestion
   src = fetchurl {
      url = "mirror://cpan/authors/id/D/DA/DANBERR/Sys-Virt-v6.3.0.tar.gz";
      sha256 = "6333fe3c554322fec5a3e1890b08a4ea4f39b0fbb506b3592688a5785a488f39";
    };
```
