From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 21:50:07 +0000
Message-ID: <161003.rc813352182@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc813092424@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc813092424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813352182
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -104,6 +104,7 @@ mkYarnPackage rec {
>      extraEntries = ''
>        StartupWMClass=element
>        MimeType=x-scheme-handler/element;
> +      X-macOS-Squircle=true

I spent some time playing with this a bit more. I was wrong. There is no logic to how macOS creates the squircle. It just masks the underlying icon with the squircle mask. I just happened to find icons that looked bad when that was done. For something like kitty’s icon, you’d probably want to composite it with a background color. Otherwise, you always get black. When I push my other change, I’ll go ahead and make the squircle the default.
