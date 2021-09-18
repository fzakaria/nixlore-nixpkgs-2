From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra's webkit-gtk is a cache-miss for anyone with nixpkgs.config.pulseaudio enabled...
Date: Sat, 18 Sep 2021 00:23:24 +0000
Message-ID: <138332.c922145139@nixpkgs.nixlore.dev>
In-Reply-To: <138332@nixpkgs.nixlore.dev>
References: <138332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138332#issuecomment-922145139
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like it maps to a more generic issue:

Many things are built with: `pulseSupport = config.pulseaudio or true` but also many things are built with `pulseSupport = config.pulseaudio or false`.

The point being, if a user has set `nixpkgs.config.pulseaudio` they override the default (and thus cached) result for some number of packages.

When https://github.com/NixOS/nixpkgs/pull/136735 was merged, it included this as a new input for `libopenmpt`:

`, usePulseAudio ? config.pulseaudio or false`

Thus, any user that had `config.pulseaudio = true` set, will start having to build `libopenmpt` and its dependents (including webkit-gtk) from source.

Quick thoughts:
1. We should have a policy for what this defaults to.
2. We could consider just removing this option (because what, are we going to add another global option for pipewire, etc?) (though I realize this will be a tough sell, some folks are probably happy to be able to disable this)
