From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 13:41:18 +0000
Message-ID: <194310.rc986882311@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986875607@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986875607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r986882311
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/deps.nix b/pkgs/tools/networking/curl-impersonate/deps.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-HsDIkd1x5IH49fUF07dJaabMIMsQygW+NI7GneULpA8=";
> +  };
> +
> +  "nghttp2-1.46.0.tar.bz2" = fetchurl {
> +    url = "https://github.com/nghttp2/nghttp2/releases/download/v1.46.0/nghttp2-1.46.0.tar.bz2";
> +    hash = "sha256-moKXjIcAcbdp8n0riBkct3/clFpRwdaFx/YafhP8Ryk=";
> +  };
> +}

I would worry if we changed the versions too much, the TLS fingerprints may no longer match the browsers it is supposed to be impersonating or the patches from the project may not apply cleanly. Admittedly I did not test that theory, so it is possible using our dependencies could be fine
