From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Thu, 13 Oct 2022 18:15:36 +0000
Message-ID: <194479.rc994975622@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987398175@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987398175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r994975622
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchzip {
> +    url = "https://dl.google.com/widevine-cdm/${version}-linux-x64.zip";
> +    sha256 = "sha256-f2kAkP+s3fB+krEZsiujEoI4oznkzSyaIB/CRJZWlXE=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    install -vD manifest.json $out/share/google/chrome/WidevineCdm/manifest.json

That is done. I reverted the changes I did on `vivaldi-widevine` and added myself as the only maintainer of the new `widevine-cdm` package.
