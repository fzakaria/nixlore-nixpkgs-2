From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sat, 01 Oct 2022 06:33:28 +0000
Message-ID: <193600.c1264263814@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1264263814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.05 will end relatively soon, so I think we can keep that one as it is.  But for future I believe it would make sense to unify the approaches in unstable and stable (stable e.g. since 22.11, if we decide soon).

As the build farm is now, with on-demand scaling of builders for both `*-linux`, I think it should be fine to include both platforms in the main big channel.  (and hope there won't be difficult regressions specific to aarch64-linux)  But if we go that way, I see no sense in keeping the `nixos-22.11-aarch64` jobset and channel, except perhaps as redirect.  I mean, if we wanted a separate channel in addition to one with both platforms, it would surely be for x86_64, right? (that would open the question of which should be the default, too)
