From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rl2009.xml: Mention wrapMpv's new interface
Date: Thu, 11 Jun 2020 12:31:12 +0000
Message-ID: <89208.c642612861@nixpkgs.nixlore.dev>
In-Reply-To: <89208@nixpkgs.nixlore.dev>
References: <89208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89208#issuecomment-642612861
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I switched from `super.wrapMpv` to `self.wrapMpv` in my example
above. It applied the override script just fine here.

To be perfectly clear, I don’t think it’s optional that we provide a
backwards-compatible `mpv-with-scripts` symbol. We can’t just make breaking
changes like these if there is a viable migration path.

On Wed, Jun 10, 2020 at 12:55 PM Doron Behar <notifications@github.com>
wrote:

> @Profpatsch <https://github.com/Profpatsch> if you'll apply that diff and
> run:
>
> nix-build -A mpv-with-scripts
>
> You should be able to get a working mpv wrapper. But if you will add this
> overlay to your nixpkgs' config:
>
> self: super:
>
> {
>   test-mpv-with-scripts = super.mpv-with-scripts.override {
>     scripts = [ super.mpvScripts.mpris ];
>   };
> }
>
> And run:
>
> nix-build -A test-mpv-with-scripts
>
> You should be able to see that:
>
> cat result/bin/mpv | grep mpris.so
>
> is empty - meaning the .override wasn't applied.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/89208#issuecomment-641924643>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZVOPNDQBBUWCH7SM23RV5RB3ANCNFSM4NOUK23Q>
> .
>
