From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 107.0.1418.52 -> 111.0.1661.44
Date: Fri, 10 Mar 2023 16:05:31 +0000
Message-ID: <218037.rc1132566544@nixpkgs.nixlore.dev>
In-Reply-To: <218037.rc1122244158@nixpkgs.nixlore.dev>
References: <218037@nixpkgs.nixlore.dev> <218037.rc1122244158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218037#discussion_r1132566544
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
> @@ -126,10 +123,6 @@ stdenv.mkDerivation rec {
>        --set-rpath "${libPath.libGLESv2}" \
>        opt/microsoft/${shortName}/libGLESv2.so
>  
> -    patchelf \
> -      --set-rpath "${libPath.libsmartscreen}" \
> -      opt/microsoft/${shortName}/libsmartscreen.so

In support of @JonaEnz's point: Note that `libsmartscreenn` (with the double `n` at the end), is apparently the *new* Microsoft SmartScreen (for example, see [source 1](https://techcommunity.microsoft.com/t5/discussions/smartscreen-is-cause-of-consistent-page-download-delays/m-p/3572750/highlight/true#M54146) and [source 2](https://endpointcave.com/how-to-configure-microsoft-defender-smartscreen-via-microsoft-intune/)) and the derivation contained the new SmartScreen already.
