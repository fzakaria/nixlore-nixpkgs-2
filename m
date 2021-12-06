From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix some places where python2 packages fail to evaluate.
Date: Mon, 06 Dec 2021 07:05:21 +0000
Message-ID: <148328.c986494595@nixpkgs.nixlore.dev>
In-Reply-To: <148328@nixpkgs.nixlore.dev>
References: <148328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148328#issuecomment-986494595
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only disabled on py2, but the py2 set of packages inherits from the
py3 set, so we need to override the inherited packages to disable them.

On Sat., Dec. 4, 2021, 18:07 Sandro, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/python2-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/148328#discussion_r762496441>:
>
> > @@ -12,7 +12,7 @@ with self; with super; {
>      inherit (pkgs) antlr4;
>    };
>
> -  appleseed = toPythonModule (pkgs.appleseed.override { inherit (self) python; });
> +  appleseed = disabled super.appleseed;
>
> If it is always disabled we can also remove it.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/148328#pullrequestreview-823340359>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACFJKFKGPUAJRKW5ZPH2G3UPK3LNANCNFSM5JIDYCEQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
