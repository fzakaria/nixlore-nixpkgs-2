From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anilibria-winmaclinux: init at 1.2.9
Date: Mon, 31 Jul 2023 13:23:45 +0000
Message-ID: <243158.rc1279290960@nixpkgs.nixlore.dev>
In-Reply-To: <243158.rc1279269907@nixpkgs.nixlore.dev>
References: <243158@nixpkgs.nixlore.dev> <243158.rc1279269907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243158#discussion_r1279290960
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anilibria-winmaclinux/default.nix b/pkgs/applications/video/anilibria-winmaclinux/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace AniLibria.pro \
> +      --replace "\$\$PREFIX" '${placeholder "out"}'
> +  '';
> +
> +  qtWrapperArgs = [
> +    "--prefix GST_PLUGIN_PATH : ${gstreamerPath}"

No, it's not enough, I tested it, the video player doesn't work
