From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: enable O3 optimization
Date: Fri, 03 Jun 2022 12:13:25 +0000
Message-ID: <175820.rc888886903@nixpkgs.nixlore.dev>
In-Reply-To: <175820.patch.64e09fac3d6b@nixpkgs.nixlore.dev>
References: <175820@nixpkgs.nixlore.dev> <175820.patch.64e09fac3d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175820#discussion_r888886903
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -137,6 +137,9 @@ let
>            (lib.enableFeature docSupport "install-doc")
>            (lib.withFeature jemallocSupport "jemalloc")
>            (lib.withFeatureAs docSupport "ridir" "${placeholder "devdoc"}/share/ri")
> +          # ruby enables -O3 for gcc, however our compiler hardening wrapper
> +          # disable it again.

do you know what the rationale is for disabling O3, is it for reproducibility purposes?
