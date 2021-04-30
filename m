From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Don't fail to build when d3d isn't built
Date: Fri, 30 Apr 2021 06:30:53 +0000
Message-ID: <121139.c829873622@nixpkgs.nixlore.dev>
In-Reply-To: <121139@nixpkgs.nixlore.dev>
References: <121139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121139#issuecomment-829873622
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the point is that it might be missing. It's missing with the settings I use.

---元のメッセージ---
　 2021年4月30日 1:48, Sandroに が送信

> @SuperSandro2000 commented on this pull request.
>
> ---------------------------------------------------------------
>
> In [pkgs/development/libraries/mesa/default.nix](https://github.com/NixOS/nixpkgs/pull/121139#discussion_r623531711):
>
>>
>      # remove pkgconfig files for GL/EGL; they are provided by libGL.
>      rm -f $dev/lib/pkgconfig/{gl,egl}.pc
>
>      # Move development files for libraries in $drivers to $driversdev
>      mkdir -p $driversdev/include
> -    mv $dev/include/xa_* $dev/include/d3d* $driversdev/include
> +    mv $dev/include/xa_* $dev/include/d3d* -t $driversdev/include || true
>
> I think using a condition here would be better otherwise we might miss if $dev/include/xa_* is missing.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/121139#pullrequestreview-648802086), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AFINPUBKQE6BGVLGMTZHXADTLID7HANCNFSM43ZNDQMA).
