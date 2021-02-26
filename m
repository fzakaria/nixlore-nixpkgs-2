From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 13:59:55 +0000
Message-ID: <114297.rc583656774@nixpkgs.nixlore.dev>
In-Reply-To: <114297.rc583633260@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.rc583633260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583656774
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -39,7 +38,8 @@ in stdenv.mkDerivation {
>    postFixup = ''
>      for pls in $out/bin/{ibfindnodesusing.pl,ibidsverify.pl}; do
>        echo "wrapping $pls"
> -      wrapProgram $pls --prefix PERL5LIB : "$out/${perl.libPrefix}"
> +      substituteInPlace $pls --replace \
> +        "${perl}/bin/perl" "${perl}/bin/perl -I $out/${perl.libPrefix}"

Ideally yes, but I can't add `$out/${perl.libPrefix}` using perl.withPackages. This is one of the exceptional cases I mentioned.
