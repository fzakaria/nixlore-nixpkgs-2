From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 05 Jul 2023 21:09:50 +0000
Message-ID: <177272.c1622515813@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1622515813
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention that before using `check` I tried to put in there assertions, but unfortunately those seem to be rather specific to NixOS and not a general module system feature.

There are some more weird things going on though. Because even when ignoring the check, the error messages are bad: Any mistakes in the `meta.problems` declaration simply yield "expected attribute set of (submodule)", which isn't really helpful. Usually, in a module system it would say something like that "message" is missing or something.

On the Nixpkgs config side, it is even more confusing: there, the type check does not seem to work at all in the submodule. I've added `{ kind = "foo"; handler = "bar"; }` to the matchers (and it is forced during evaluation, I'm pretty sure), and it didn't complain at all about the handler not being a value from the specified enum.
