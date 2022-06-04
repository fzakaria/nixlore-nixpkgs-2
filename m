From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: enable O3 optimization
Date: Sat, 04 Jun 2022 05:13:43 +0000
Message-ID: <175820.rc889481863@nixpkgs.nixlore.dev>
In-Reply-To: <175820.rc888886903@nixpkgs.nixlore.dev>
References: <175820@nixpkgs.nixlore.dev> <175820.rc888886903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175820#discussion_r889481863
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

It does not disable `-O3` explicitly but enables optimization with `-O2` in the hardening wrapper as this is required for `_FORTIFY_SOURCE` hardening: https://github.com/NixOS/nixpkgs/blob/7f5523d1333ca8ec626612e17cb8f63c9a621450/pkgs/build-support/cc-wrapper/add-hardening.sh#L41
