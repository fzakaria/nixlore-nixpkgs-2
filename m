From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 15:01:29 +0000
Message-ID: <225160.rc1160761984@nixpkgs.nixlore.dev>
In-Reply-To: <225160.rc1160756513@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev> <225160.rc1160756513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160#discussion_r1160761984
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l2-relayd/default.nix b/pkgs/os-specific/linux/v4l2-relayd/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace /usr/bin/v4l2-relayd $out/bin/v4l2-relayd \
> +      --replace /etc/default $out/etc/default \
> +      --replace "DeviceAllow=char-video4linux" ""
> +
> +    substituteInPlace $out/etc/default/v4l2-relayd \
> +      --replace 'FORMAT=YUY2' 'FORMAT=NV12' \
> +      --replace 'CARD_LABEL="Virtual Camera"' 'CARD_LABEL="Intel MIPI Camera"' \
> +      --replace 'VIDEOSRC="videotestsrc"' 'VIDEOSRC="icamerasrc"'

agreed. as mentioned in the description.
the question tho is: do that in the context of this PR or at a later point?
i dont think `v4l2-relayd` is used for anything but this kind of thing.
