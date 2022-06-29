From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Wed, 29 Jun 2022 13:11:06 +0000
Message-ID: <179172.c1169962205@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1169962205
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which would result in yet another error message, which might even harder to explain.

It even took me an hour to pinpoint and confirm the issue within `statix` repository and then making sure `gitignoreSource` was really the issue.

Perhaps "no error" is too much of expectation from my side, though how ever the error happens, it needs to be better traceable to where it actually comes from.

Or is there a way to just not search for `~/.gitignore` at all? It doesn't even exist on my system at all. Instead home manager created it at `$XDG_CONFIG_HOME/git/ignore`, this is not considered by the function at all.

Perhaps if there was a way to check whether or not we are in pure eval mode and skip disallowed pathes?

As the function is already impure, I think it would be a sane fallback in pure eval mode.
