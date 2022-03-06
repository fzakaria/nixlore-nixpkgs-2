From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin update disabler no longer functional
Date: Sun, 06 Mar 2022 15:46:59 +0000
Message-ID: <163019.c1059986570@nixpkgs.nixlore.dev>
In-Reply-To: <163019@nixpkgs.nixlore.dev>
References: <163019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163019#issuecomment-1059986570
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `firefox-bin-unwrapped` contains `policies = { DisableAppUpdate = true; }`, [the wrapped `firefox-bin` only sets it if you use `nixExtensions`](https://github.com/NixOS/nixpkgs/blob/3af4b065f1ba10c0a78a0b42237aa29d7e212472/pkgs/applications/networking/browsers/firefox/wrapper.nix#L108), otherwise they default to `{}`.

I use `wrapFirefox firefox-bin-unwrapped { extraPolicies.DisableAppUpdate = true; }` to work around this because it appeared to be intentional but the default should probably be changed - I'm not sure why it's optional in the wrapper, that seems to have been introduced in #105796 for some reason?
