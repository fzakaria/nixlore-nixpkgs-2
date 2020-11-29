From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build, blocks 20.09 and unstable
Date: Sun, 29 Nov 2020 16:32:42 +0000
Message-ID: <103070.c735420575@nixpkgs.nixlore.dev>
In-Reply-To: <103070@nixpkgs.nixlore.dev>
References: <103070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103070#issuecomment-735420575
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh Do they need to be restarted because the build actually hangs, or are theses packages just so resource intensive that the build times out sometimes before they have finished to build?
While investigating #104678 I just discovered that the phenomenon of having to build thunderbird locally is usually caused by thunderbird builds timing out, causing the channel to be advanced without a binary-cached thunderbird. https://hydra.nixos.org/job/nixos/release-20.09/nixpkgs.thunderbird.x86_64-linux

Maybe it could help to increase the timeout limit for these specific builds.
