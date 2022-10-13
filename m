From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjust recent attribute deprecations
Date: Thu, 13 Oct 2022 10:59:52 +0000
Message-ID: <195702.c1277427206@nixpkgs.nixlore.dev>
In-Reply-To: <195702@nixpkgs.nixlore.dev>
References: <195702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195702#issuecomment-1277427206
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/rfcs/pull/127, it will be possible to have warnings for aliases. I plan on implementing this as a follow-up to the RFC as soon as #177272 is merged.

My rough idea so far for this:

- Have a local `injectWarning` function in `aliases.nix`, and change all aliases to the form `some-pkg = injectWarning "some-pkg has been renamed to other-pkg" other-pkg`;
- The warning kind will be `alias`. Used aliases will contain to fail evaluation if used, but adding `"*.alias"` to `config.ignoreWarnings` will print a trace warning instead.
- I haven't decided on whether `"*.alias"` should be part of the default value for `config.ignoreWarnigns`. Maybe have it in there but only on the stable channels?
- Depending on how we decide on those default values, removing aliases might involve a second stage with a kind `removal` warning for some time. Not sure about that either.
