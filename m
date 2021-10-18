From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 21:19:41 +0000
Message-ID: <142015.c946175200@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946175200
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you can't currently can't build the latest kernel for arm64 boards like the Pi 4 I see this as a valid fix.

Without providing the module in stage-1 by default, we're realistically breaking the feature for end-users. Any currently in-use system which relies on simplefb for stage-1 display output will stop providing display out in stage-1. In turn this means that if there was something like full disk encryption in use, the user cannot see that they are asked for their passphrase.

The appropriate "while waiting" fix is to `DRM_SIMPLEDRM=n` and keep `FB_SIMPLE=y`.

Furthermore correct `SYSFB_SIMPLEFB+DRM_SIMPLEDRM` use will **require** that aforementioned refactor of the modules handling in stage-1. Otherwise we could be breaking `efifb` and `vesafb`.
