From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Mon, 23 May 2022 22:03:03 +0000
Message-ID: <120352.c1135179146@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-1135179146
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the heads up!

I've patched the gio problem using the f7d6d3a commit, which let me package the v17_beta in #173937 . I have, however, a few questions I'd like to clarify, if I may.

1. How strict is the versioning requirement for the dependencies? In particular, I'm interested in `asio`: we have `asio 1.16.1` in Nixpkgs, while `openvpn3-linux` has a submodule for `asio 1.18.2` and the upstream version is `asio 1.22.1`. I didn't manage to find anything related to `asio` in builds logs, so I am scared of it being able to introduce silent problems. Will we be warned in case the dependency is incompatible?
2. Related: can we just ship our versions of dependencies and expect the build to break loudly instead of silently if things go wrong?
3. Any chance for zsh/fish completions? Pretty please? :)

I apologize if any of those questions sound dumb, as I'm not too involved with open source community and don't know how things are usually done. I have, however, already taken it upon myself to invest my time into packaging `openvpn3`, so I'd like to do it properly.
