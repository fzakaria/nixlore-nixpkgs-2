From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sat, 10 Dec 2022 23:59:41 +0000
Message-ID: <205543.c1345411995@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345411995
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So unfortunately, the CLI implements its own open external browser callback.
> https://gitlab.com/openconnect/openconnect/-/blob/22395d47ec27f1c98929d225ef18a3deb5a197fb/main.c#L2254-2257

If I understand the pieces of code you sent correctly, openconnect has two types of external browser fallbacks - the `--external-browser` CLI option, and the `DEFAULT_EXTERNAL_BROWSER`/`xdg-open` mechanism. The former needs to be enabled explicitly when using the CLI, while in the case that `xdg-open` was picked up during the build, the latter is a default for libopenconnect.

> though with this change, the library will now behave the same way as the CLI

So the CLI *does* try to open a browser regardless of the `--external-browser` option? I'm a bit confused here.
