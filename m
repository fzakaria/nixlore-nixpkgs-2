From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 23:03:28 +0000
Message-ID: <194479.rc987398175@nixpkgs.nixlore.dev>
In-Reply-To: <194479.patch.7d44e664ca57@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.patch.7d44e664ca57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987398175
X-GitHub-Login: nrdxp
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

There isn't really a good reason to have all these subpaths. We can just dump it in lib.

I have a minimal version of this derivation here for example:
https://github.com/nrdxp/nrdos/blob/master/src/display/packages/widevine.nix

And it works just fine
