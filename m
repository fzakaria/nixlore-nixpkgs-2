From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: patch to permit our language-docker version
Date: Fri, 05 Nov 2021 10:45:21 +0000
Message-ID: <144725.c961792608@nixpkgs.nixlore.dev>
In-Reply-To: <144725@nixpkgs.nixlore.dev>
References: <144725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144725#issuecomment-961792608
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can put it on a fork. The original commit itself touches some more
files which don't cleanly apply however.

On Fri, 5 Nov 2021, 5:47 pm Dennis Gosnell, ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/haskell-modules/configuration-common.nix
> <https://github.com/NixOS/nixpkgs/pull/144725#discussion_r743517124>:
>
> > @@ -2061,4 +2056,11 @@ EOT
>      stripLen = 1;
>    });
>
> +  # 2021-11-05: patch to permit our language-docker version
> +  # This is based on c931c0a9689cd6dff4d2083fa002414c1f08a586 from
> +  # language-docker upstream
> +  hadolint = appendPatch (super.hadolint.override {
> +    language-docker = self.language-docker_10_3_0;
> +  }) ./patches/hadolint-language-docker-bump.patch;
>
> Would you be able to get this with fetchpatch?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/144725#pullrequestreview-798677087>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXHKDERDZULAEU6LJKDUKORY5ANCNFSM5HNNPMUA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
