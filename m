From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 19:16:40 +0000
Message-ID: <91291.rc573162821@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572466785@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572466785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r573162821
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/default.nix b/pkgs/applications/misc/openlp/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +# qt deps
> +, qtbase, qttools, qtmultimedia
> +
> +# optional deps
> +, pdfSupport ? false, mupdf ? null, ghostscript ? null
> +, presentationSupport ? false, libreoffice-unwrapped ? null, enableVlc ? false
> +, gstreamerSupport ? false, gst_all_1 ? null, gstPlugins ? (gst: [

I removed ghostscript and all `null`s, and added a real check for a non-empty gstPlugin list in 660a3abb0850535093bff14b1c8bca56a6ef8cb1. I also renamed `enableVlc` to `vlcSupport` to be consistent.
