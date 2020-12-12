From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Sat, 12 Dec 2020 17:01:24 +0000
Message-ID: <106617.rc541668179@nixpkgs.nixlore.dev>
In-Reply-To: <106617.rc541571034@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev> <106617.rc541571034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#discussion_r541668179
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -341,14 +341,6 @@ buildStdenv.mkDerivation ({
>      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
>    '';
>  
> -  postFixup = lib.optionalString buildStdenv.isLinux ''

No, it still executes and functions as a web browser. Both are optional runtime libraries and firefox can function fine without them. That being said it does degrade the feature set provided by firefox-unwrapped. Namely firefox goes back to using non-native notifications and there is no more screensaver inhibitor. I am not sure if that is a problem though since firefox-unwrapped already lacks things like VA-API, audio, etc.
