From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 15:55:11 +0000
Message-ID: <92936.c657240913@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-657240913
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing the dance via the socket-activated gpg-agent.service in each users' systemd session was mostly done to avoid shipping the whole runtime closure of all (also graphical) pinentry flavours, and to provide a way to select the flavour (https://github.com/NixOS/nixpkgs/pull/71095), but as written in https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-645270366, discovering from `$PATH` for gpg as well might help in some usecases.

We might want to open a discussion with the GnuPG people about why pinentry discovery there is the way it is, and why it's not defaulting to looking for it in `$PATH` if it's neither set in `gpg-agent.conf`, nor in `--pinentry-program`.

I'd like to understand the reasoning on why it currently doesn't do that (and if `yubikey-agent`/`pass` doing differently is actually a footgun - if it's not, I'm all for adding it to its `$PATH` as suggested in https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453308280).
