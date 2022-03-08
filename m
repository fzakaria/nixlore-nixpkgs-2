From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Tue, 08 Mar 2022 14:55:22 +0000
Message-ID: <132617.c1061864826@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-1061864826
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a long term goal of rebuilding stdenv or stdenvNoCC using a new
modular format.

Right now it's subtractive rather than additive which makes it difficult to
think through.

On Tue, Mar 8, 2022, 1:26 AM Robert Hensing ***@***.***>
wrote:

> @roberth <https://github.com/roberth> I don’t think anything in
> mkMinimalShell goes against what you are saying.
>
> My only concern is that it may not achieve its end goal, but that doesn't
> mean that it doesn't have value. As I said, I won't oppose incremental
> changes like this PR.
>
> barest (smallest) unit first to start and everything else should compose
> on top of it.
>
> This is a good goal, but you'll be duplicating significant parts of
> "stdenv". We already have a NixOS way of configuring the environment and a
> stdenv/setup/mkDerivation way of configuring environments. Will this create
> a third way of doing things?
>
> Perhaps a better angle for implementing this is to modularize stdenv. We
> have stdenvNoCC which, as the name suggests, does not include the C
> compiler. Similarly, you could define more minimal "env"s. I'd stay away
> from negations like "NoCC" and construct ones that are minimal with respect
> to some goal. Maybe you could have setupenv which relies on an impure
> environment, but runs setup.sh; shenv which builds on that but makes the
> shell pure; unixenv which adds a small number of programs used in
> scripts; busyboxenv, etc.
> This feels like bootstrapping, but I don't know if these
> distinctions/layers are useful for that. As far as I'm concerned, these
> envs' dependencies should all be built with the usual stdenv, to keep
> things simple.
>
> By using those minimal envs, you can modularize shells using the same
> functionality that is used for builds, such as the setup hooks, and you
> don't have to introduce a third way of doing things.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-1061574060>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAETXDTCPV7SR57ISBXSKH3U64MOFANCNFSM5BQG55SA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
