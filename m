From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Tue, 20 Sep 2022 13:41:59 +0000
Message-ID: <191729.rc975381827@nixpkgs.nixlore.dev>
In-Reply-To: <191729.rc973739419@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.rc973739419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r975381827
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,156 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gstreamer
> +  ]
> +  ++ lib.optionals (!stdenv.isDarwin) [
> +    gtk

wrapGAppsHook was not included in any wxgtk version. It seems to be not necessary.
