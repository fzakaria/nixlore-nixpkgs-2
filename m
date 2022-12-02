From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos-22.11] pulseaudio bluetooth broken: Could not create aptX capsfilter element
Date: Fri, 02 Dec 2022 18:49:37 +0000
Message-ID: <203919.c1335675128@nixpkgs.nixlore.dev>
In-Reply-To: <203919@nixpkgs.nixlore.dev>
References: <203919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203919#issuecomment-1335675128
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this error is caused by my own config, see [#198617 (comment)](https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1333760627).

Well, it's a bit more complicated than that. (And some state I missed in my testing confused me a bit.) TL;DR: since 3871f8be8d6de48d5f094fbe90a09e42cc0b289c pulseaudio service files have been using unwrapped binaries, which means things like aptX codec is unavailable.
