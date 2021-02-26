From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 13:21:02 +0000
Message-ID: <114297.rc583633260@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583633260
X-GitHub-Login: markuskowa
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

Looking at the output, it seems to work. However, shouldn't the modified Perl environment be in `buildInputs`, such that the `fixupPhase` can automatically fix the shebang?
