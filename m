From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 21 Sep 2023 12:45:09 +0000
Message-ID: <253876.c1729495061@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1729495061
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged it as we can tweak things later, merging this doesn't break anything and it avoids having PRs die, as has happened often enough.

The specific test driver change (2>/dev/null) only changes stderr from being printed out via the console to not being printed out. It can be reverted individually, doesn't change test behavior and should not be used as an argument of "let's revert the whole thing". You can revert that one, I'm fine with it.

The changes in detail that I'm aware which are not just refactors of the module:
- One new pam service, behind an mkIf
- SETENV is not supported on sudo-rs so it's off when sudo-rs is detected

> it contains edge cases and subtelties and I am not so sure you are promising here to deal with them moving forward.

@nbraud added her to the maintainers for the module. That looks like she is.

This PR was open for two weeks. We explicitly solicited input on it. We got that. We did stuff, like later the tests got split, as requested. We insist on the module considering it really is a pain in the ass, considering the diff is already just two things and that's it.

The only open issue, at the time of merge, was the module. The tests got split. Feel free to bring up what wasn't resolved.
