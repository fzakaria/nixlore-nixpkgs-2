From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom crashes when opening the "select file" modal
Date: Tue, 07 Jul 2020 01:53:42 +0000
Message-ID: <92487.c654552010@nixpkgs.nixlore.dev>
In-Reply-To: <92487@nixpkgs.nixlore.dev>
References: <92487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92487#issuecomment-654552010
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that you should check `/bin/atom` in the atom package.

But now I looked into it and the issue is that Atom does not use the generic builder, which all setup hooks depend on, but does its own thing:

https://github.com/NixOS/nixpkgs/blob/7403a99091311e09add64ef591d3f6503b223b46/pkgs/applications/editors/atom/default.nix#L44-L73

In particular, it does not run `preFixupPhases`, which is necessary for `wrapGAppsHook` to work.

cc Atom maintainers @offlinehacker @nequissimus @ysndr
