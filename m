From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 23:18:57 +0000
Message-ID: <194479.rc987405170@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc987398175@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc987398175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987405170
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

You are right. I copied the package `vivaldi-widevine` (see https://github.com/NixOS/nixpkgs/pull/194479/commits/5ef711b74148e6660b4ed7e97a2c2970adb3fcfd#diff-bde983dda613c89bbc071aec925d51f4fbc5b59a313024c42ec3d0606a188702) and in order to keep BC I should left these paths unmodified.

Maybe I should create a completely new package and revert the changes I have done on `vivaldi-widevine`? What do you think?
