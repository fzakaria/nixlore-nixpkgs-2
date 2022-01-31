From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 19:29:56 +0000
Message-ID: <147557.c1026131646@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1026131646
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eddyb are you seeing it not work somewhere? It's working correctly for me with vscode and google-chrome-stable.

I was testing with the `chromium` package - since it seemed like the same line got copy-pasted everywhere, I didn't expect it to work anywhere, but maybe the context is subtly different?

**EDIT**: okay, yeah, rereading the comment above, `gappsWrapperArgs+=(` is very likely giving you one extra level of `escapeShellArg` to make it work. Ideally this would always be added to a Nix "wrapper args" variable instead of directly inline.
