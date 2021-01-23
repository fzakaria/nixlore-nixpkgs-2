From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-plugins-good: Add optional qt5Support
Date: Sat, 23 Jan 2021 17:59:51 +0000
Message-ID: <110608.rc563180787@nixpkgs.nixlore.dev>
In-Reply-To: <110608.rc563176622@nixpkgs.nixlore.dev>
References: <110608@nixpkgs.nixlore.dev> <110608.rc563176622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110608#discussion_r563180787
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -102,6 +104,13 @@ stdenv.mkDerivation rec {
>    ] ++ optionals gtkSupport [
>      # for gtksink
>      gtk3
> +  ] ++ optionals qt5Support (with qt5; [

I'm not sure it's really needed... `libsForQt5.callPackage` ensures all the dependencies are using the same Qt version, which is significant for a Qt application but this is a library and I don't think any other dependency depends on Qt.
