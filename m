From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] elixir_1_6: remove
Date: Mon, 16 Nov 2020 14:31:25 +0000
Message-ID: <103971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103971
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally removed the now obsolete rebar build dependency for elixir.

###### Motivation for this change

As noted by @cw789 in his original PR https://github.com/NixOS/nixpkgs/pull/98649, rebar does not compile anymore on otp 23.

We allowed otp 23 in nixos 20.09, which means that all compilation of elixir are broken sometimes, because they depend on rebar, which does not compile on otp 23. On top of that, rebar has problems with openssl in general.

I know this drop elixir 1.6, which technically could break people using it. Elixir should be fully backward compatible, so they should be able to update to a newer one. On top of this, 1.6 was the last one depending on rebar and cannot be compiled on otp23 in the current state anyway.

So or we break anyone using otp 23 with elixir, or we break people using elixir 1.6.

I understand if the decision is to keep the current (broken) situation. @ankhers what do you think ?

###### Things done

Remove elixir 1.6. remove elixir dependency on rebar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103971
base-commit: be60a5d964592cf17a2e128b99368ee34aa5f0b3
