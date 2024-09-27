From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: Provide appstream metadata
Date: Fri, 27 Sep 2024 19:29:14 +0000
Message-ID: <209512.rc1779066765@nixpkgs.nixlore.dev>
In-Reply-To: <209512.patch.eb1b85f651ef@nixpkgs.nixlore.dev>
References: <209512@nixpkgs.nixlore.dev> <209512.patch.eb1b85f651ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209512#discussion_r1779066765
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -6,7 +6,9 @@
>  , binaryName ? "firefox"
>  , application ? "browser"
>  , applicationName ? "Mozilla Firefox"
> +, appstreamMetadataSourceFile ? "../taskcluster/docker/${pname}-flatpak/${distributionId}.appdata.xml.in"
>  , branding ? null
> +, distributionId ? "org.mozilla.firefox"

Should this possibly also be used for setting `--with-distribution-id` in `configureFlags` too? Or is it intentional that the baked-in and appstream distribution-id differ?
