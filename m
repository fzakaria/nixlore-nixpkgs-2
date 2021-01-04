From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Mon, 04 Jan 2021 15:18:47 +0000
Message-ID: <108363.c754036028@nixpkgs.nixlore.dev>
In-Reply-To: <108363@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#issuecomment-754036028
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few high-level thoughts:

I'm not fond of importing the vim script and monkey-patching it.  As much as I am normally opposed to copying code, this introduces a hidden dependency, and a surprising one.  If a Vim maintainer changes something trivial about that script, they would break Kakoune's plugins, which is "surprising" a la "principle of least surprise".  Copying it might be better.  Moving shared functionality into something intended to be a library, if there is one for python routines, would be a non-fragile way of deduplicating the functionality.

Boiling down to a repo list is nice, but it seems like every plugin would need to update `overrides.nix` anyway, at least for the license and probably for more meta.  That makes adding plugins a bit more confusing, and smells like "shotgun surgery".

Last, the default `installPhase` doesn't copy files to the kakoune autoload directory, so the plugins will not get loaded, unless they do so in `overrides.nix`.
