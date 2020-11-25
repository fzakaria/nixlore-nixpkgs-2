From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 12:59:31 +0000
Message-ID: <104865.rc530355576@nixpkgs.nixlore.dev>
In-Reply-To: <104865.rc530217764@nixpkgs.nixlore.dev>
References: <104865@nixpkgs.nixlore.dev> <104865.rc530217764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865#discussion_r530355576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -45,6 +45,7 @@
>  , swiftSupport       ? false,          swift         ? null
>  , theoraSupport      ? true,           libtheora     ? null
>  , vaapiSupport       ? stdenv.isLinux, libva         ? null
> +, sixelSupport       ? true,           libsixel      ? null

@SuperSandro2000 I'm actually wondering if we want to provide a second package (e.g. `mpvFull`) that has all features enabled for people who don't care about size etc., but about having all features. Something similar happens e.g. with `diffoscope`, `curl` or ` python`. Just grep for e.g. `Full` on `all-packages.nix` to get a few more examples.

@prusnak while I appreciate everyone who invests free time in helping out maintaining `nixpkgs`, I'd like to mention here that I'm not a big fan of those low-impact nitpicks that don't really have an actual benefit and can be taken up by either a tool or the next time someone touches the package. You may have noticed that we had several policy discussions in the past regarding the contribution process and one of the issues a lot of people have is that our PR queue is steadily growing and a lot of PRs stall because of that. Feel free to disagree (I mean, I want to mention it here, but I don't intend to speak speak for the project and there's no actual policy around that), but I think that those sort of reviews kind of help slowing down the merge process.
