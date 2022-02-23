From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 17:19:34 +0000
Message-ID: <161003.rc813130935@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc813092424@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc813092424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813130935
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

I though about it, but Apple’s algorithm only seems to work well when the icon has a solid background. Of the icons I tried (Element, FFXIV, kitty, and File Roller), Element was the only one that looked okay.

FFXIV got mangled, and kitty lost half the icon (because the squircle background is always black regardless of the icon). File Roller was technically fine, but macOS shrunk it down instead of cropping it. I think it would have looked better and closer to the original design if it were cropped.

Given the potential for problems, I erred on the side of preserving upstream’s icons over trying to force them into the macOS 11+ style. If it turns out most apps are actually fine with doing that, and these are actually rare cases, the default can be changed.

Actually, if we did that, it might be worth looking at doing the work ourselves, so we can have control over the output (background color, crop versus shrink, etc). That might not be a bad idea for a future change, but it’s probably beyond the scope of this PR.
