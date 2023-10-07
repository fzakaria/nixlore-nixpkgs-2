From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sat, 07 Oct 2023 22:55:44 +0000
Message-ID: <259240.c1751848153@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751848153
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I implemented something that works in my testing ^^'

The `genLabels` function generates the labels recursively which means that ` { foo.bar = "baz"; }` evaluates to the string `"-l foo.bar='baz'"`.

Do you think this extra helper is necessary or do you think an implementation where there are no nested attribute sets is better? (like that: ` { "foo.bar" = "baz" }`; would certainly be less complicated to implement)

Another thing that came to my mind is the support for other types like `bool` or `int`. Right now the function takes only `int` types in addition to `str` and the serialization is handled by `escapeShellArg` (which converts `true` into `1`, `false` to `''`which _is most certainly_ a problem depending on which container image is in use?) So should we maybe take only `str`s? Create another helper for dealing with `bool`s (or does maybe one already exist)?

Again - Thank you!
