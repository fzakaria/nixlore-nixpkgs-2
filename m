From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matrix entry from manual does not work due to nginx' add_header restrictions
Date: Thu, 25 Jul 2024 16:01:36 +0000
Message-ID: <128506.c2250804198@nixpkgs.nixlore.dev>
In-Reply-To: <128506@nixpkgs.nixlore.dev>
References: <128506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128506#issuecomment-2250804198
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into gixy's `origins` rule, which is meant for Referer validation. Except what I'm doing is not validating the Referer, I do not care if it is invalid, I just need to tweak some behaviour depending on the Referer. 

[Gixy's documentation](https://github.com/yandex/gixy/blob/master/docs/en/plugins/origins.md) does not state a way to fix this "medium" severity issue, and after a lot of trial-and-error, I could not figure it out. It makes up lots of strings that are not even valid URLs in the first place, and also ones that do not match the given regex, then complains about these matching. It even complains about the regex if it matches *only* the intended URL. I don't understand what the issue with that would be, even if I were validating the Referer.

**In my opinion**,
- The fact that Gixy is run on the nginx config should be *clearly* stated in every docstring for `extraConfig`. This was not easy for me to find out in the first place.
- Failing builds on "medium" severity issues is not something I would expect. I think this should be a warning instead.
- Gixy is not meant to be used like this, especially in its unconfigured/(kind of) unconfigurable state. It seems to be less of a validator and more of a vulnerability scanner.
- Gixy's validation seems lackluster at best and counter-productive at worst. Is there really no possibility to "dry-run" nginx over the config instead?
