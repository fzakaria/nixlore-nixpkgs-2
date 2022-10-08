From: "lwthiker" <lwthiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Sat, 08 Oct 2022 08:36:18 +0000
Message-ID: <194310.rc990611917@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986875607@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986875607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r990611917
X-GitHub-Login: lwthiker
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

Hi, I just noticed this thread (I'm the author of curl-impersonate). I believe you can use whatever nghttp2 and brotli versions you'd like without it affecting the TLS signatures. I didn't see a case yet where it mattered (when I started curl-impersonate I didn't know that hence the fixed versions). Regarding nss and boringssl, it is important to use known working versions, otherwise the TLS signature might change (new TLS extensions, different default ciphers, and so on).
