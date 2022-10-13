From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Thu, 13 Oct 2022 19:46:25 +0000
Message-ID: <194479.rc995055095@nixpkgs.nixlore.dev>
In-Reply-To: <194479.patch.7d44e664ca57@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.patch.7d44e664ca57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r995055095
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchzip {
> +    url = "https://dl.google.com/widevine-cdm/${version}-linux-x64.zip";
> +    sha256 = "sha256-f2kAkP+s3fB+krEZsiujEoI4oznkzSyaIB/CRJZWlXE=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    install -vD libwidevinecdm.so $out/libwidevinecdm.so

I made my widevine cdm package years ago, but at the time [patching](https://github.com/nrdxp/nrdos/blob/master/src/display/packages/widevine.nix#L26-L28) was required or it wouldn't work correctly.

I am assuming you have tested this and it works without this rpath patch, but I just wanted to ask you explicitly to make sure.
