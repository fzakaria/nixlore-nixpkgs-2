From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-manager: Use literal newline to fix shell syntax
Date: Fri, 01 Jul 2022 12:38:53 +0000
Message-ID: <179796.rc911925784@nixpkgs.nixlore.dev>
In-Reply-To: <179796.patch.987400b84877@nixpkgs.nixlore.dev>
References: <179796@nixpkgs.nixlore.dev> <179796.patch.987400b84877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179796#discussion_r911925784
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -72,7 +72,9 @@ in
>          apply = map (d: d // {
>            manage = "desktop";
>            start = d.start
> -          + optionalString (needBGCond d) ''\n\n

The proper solution would probably be to ensure that `d.start` is always newline terminated,
but I don't have the time and energy to follow that rabbit hole.
