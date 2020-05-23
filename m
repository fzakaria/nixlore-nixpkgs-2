From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 18:13:06 +0000
Message-ID: <88645.c633109210@nixpkgs.nixlore.dev>
In-Reply-To: <88645@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#issuecomment-633109210
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also the option to bootstrap via Idris 1 with [Idris2-boot](https://github.com/edwinb/Idris2-boot) rather than using the pre-generated compiler output in the repository. Not worth blocking the package for, but maybe a note could be added for future work?

I thought about compiling `idris2-boot` as you suggested, but that would involve building `-> idris -> idris2-boot -> idris2` which seems less optimal than `precompiled scheme -> idris-boot -> idris2` since it has more dependencies and will also take significantly longer, I'd assume.

I'm open to be convinced that we should indeed go the idris2-boot route, instead; if there's good reasons not to use the current scheme way. Both ways seem to be rather flaky, since they both depend on either the pre-generated scheme or `idris2-boot` being kept up-to-date.
