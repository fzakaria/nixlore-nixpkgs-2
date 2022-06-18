From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: enable O3 optimization
Date: Sat, 18 Jun 2022 05:13:56 +0000
Message-ID: <175820.rc900699427@nixpkgs.nixlore.dev>
In-Reply-To: <175820.rc888886903@nixpkgs.nixlore.dev>
References: <175820@nixpkgs.nixlore.dev> <175820.rc888886903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175820#discussion_r900699427
X-GitHub-Login: Mic92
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

I clarified the comment.
