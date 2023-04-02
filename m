From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sun, 02 Apr 2023 14:49:02 +0000
Message-ID: <216737.rc1155325537@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1155312754@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1155312754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1155325537
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
> @@ -0,0 +1,51 @@
> [...]
> +          machine.succeed("xauth merge ${user.home}/.Xauthority")
> +
> +      with subtest("Check that logging in has given the user ownership of devices"):
> +          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
> +
> +      with subtest("Check if Budgie session components actually start"):
> +          machine.wait_until_succeeds("pgrep budgie-wm")
> +          machine.wait_for_window("budgie-wm")

Okay I downloaded a Fedora 38 Beta image, the `xwininfo -root -tree` output looks fine with mutter 44-beta-3.fc38 (https://src.fedoraproject.org/rpms/mutter/commits/f38)

![](https://user-images.githubusercontent.com/20080233/229359917-747487d5-f435-433f-87a9-63b7c5373f42.png)

But after upgrading mutter to 44.0-1.fc38, budgie-wm also disappears from the output

![](https://user-images.githubusercontent.com/20080233/229360173-404e0842-541f-42ad-8a67-740122073d90.png)

So this is *probably* a non issue. If this is an expected behavior, we probably can just  remove this line (or maybe test something that can still pass with GNOME 44). If this is not expected behavior, not sure what to do then :upside_down_face: 

I assume we can consider this as expected as long as no Fedora 38 testers complain with this? ~~It's too late here in UTC+8, I can check the upstream changes/do some bisects tomorrow~~ ~~Trying to bisect now, with a slow laptop...~~ Bisected to https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2864.
