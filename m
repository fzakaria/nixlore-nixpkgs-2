From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: apply patch providing absolute path to pipewire-media-session
Date: Wed, 10 Jun 2020 12:48:20 +0000
Message-ID: <89611.rc438094249@nixpkgs.nixlore.dev>
In-Reply-To: <89611.patch.2d544307e58c@nixpkgs.nixlore.dev>
References: <89611@nixpkgs.nixlore.dev> <89611.patch.2d544307e58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89611#discussion_r438094249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -44,6 +45,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0g149vyaigf4gzm764fcgxxci9niw19z0af9afs4diwq5xzr1qd3";
>    };
>  
> +  patches = [ (fetchpatch {
> +    # https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/263
> +    url = "https://gitlab.freedesktop.org/flokli/pipewire/-/commit/195978c75f8e9e04e826c62414a54a8cded794ea.patch";
> +    sha256 = "04wp8hnxlxbsfa946gw07w7xsrsqv4kax410kbk9wly1jcbf2rfi";
> +  })];

```suggestion
  patches = [
    # https://gitlab.freedesktop.org/pipewire/pipewire/merge_requests/263
    (fetchpatch {
      url = "https://gitlab.freedesktop.org/flokli/pipewire/commit/195978c75f8e9e04e826c62414a54a8cded794ea.patch";
      sha256 = "04wp8hnxlxbsfa946gw07w7xsrsqv4kax410kbk9wly1jcbf2rfi";
    })
  ];
```
