From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 00:11:05 +0000
Message-ID: <91291.rc572466785@nixpkgs.nixlore.dev>
In-Reply-To: <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572466785
X-GitHub-Login: SuperSandro2000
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

```suggestion
, pdfSupport ? false, mupdf, ghostscript
, presentationSupport ? false, libreoffice-unwrapped
, enableVlc ? false
, gstreamerSupport ? false, gst_all_1, gstPlugins ? (gst: [
```

``? null`` messes with overriding and can break it.
