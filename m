From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Tue, 21 Dec 2021 21:28:47 +0000
Message-ID: <151234.c999105786@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999105786
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe merge, but set wlroots = wlroots_0_14 until Sway updates?

On Tue, 21 Dec 2021, 21:12 Michael Weiss, ***@***.***> wrote:

> That's fair enough, as I said I'm absolutely fine with dropping my
> commits, I just had them ready and wanted them to be outside of my local
> checkout in case there was interest. We could just revisit this when
> someone opens an issue for this.
>
> Ok, your points are also valid. If I think about it I'd prefer to keep
> this out of this PR though as this is only about updating wlroots and
> should try to cause as little discussion as possible (it should be a simple
> bump but of course there are already a few additional design decisions that
> have to be made). Feel free to open a dedicated PR if you want ;)
>
> I feel mixed about this, IMHO if we have code to install examples (which
> we do) we should be manually saying "please build examples" to prevent this
> from silently breaking if examples ever default to false.
>
> The examples are optional and we could rewrite postFixup to detect this.
> It's also unlikely that they silently change the default and I always keep
> an eye on such changes.
>
> I mostly fear a scenario where their build system decides it will look for
> xcb-errors differently, won't find ours, and the build will start to happen
> without xcb-errors silently (as opposed to erroring if the feature was
> manually enabled).
>
> No, that's my point, unless upstream changes the default or we drop
> -Dauto_features=enabled it doesn't make a difference. And after all we
> have -Dauto_features=enabled for a reason.
>
> I think we should revert/drop my commits for now, once this lands I'm
> happy to place them in a new/separate PR and further discussion can happen
> there. I probably should have done that to begin with :)
>
> +1, thanks :) We can hopefully merge this PR soon.
>
> Regarding this PR: I'm currently waiting a bit until the first
> reverse-dependencies start to support version 0.15 but we could already
> merge it regardless, if required.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999064241>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJ3V4TQRMUVRWXCZVCTUSDNTRANCNFSM5KLCXZGQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
