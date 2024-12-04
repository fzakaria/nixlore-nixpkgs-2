From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run toString on lists in env to allow lists in env
Date: Wed, 04 Dec 2024 07:53:30 +0000
Message-ID: <217962.c2516449290@nixpkgs.nixlore.dev>
In-Reply-To: <217962@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962#issuecomment-2516449290
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have purposefully avoided that, I'd prefer keeping env.* vars consistently scalar types. If necessary people can themselves build lists and toString it before passing it to the env attrs. They then should be aware that there is no special handling of arg splitting etc in env. @globin

> Furthermore, in many, but not all cases, a separator would be expected to be inserted, usually `:`. I don't think we should make any assumptions about this either. Explicit `concatStringsSep` is good for reading and understanding, whereas implicit behavior is where we expose ourselves to silly bugs and overcomplicated compatibility behaviors. @roberth

I find those arguments compelling.

> My opinion is that moving things that should be in the environment and not bash variables should be limited to only moving the attribute from the bare derivation to the `env` attrset. Any different behaviour would be a cause for surprises.

I intend to enable structuredAttrs by default eventually.. and with that I am facing a huge number of attributes that potentially need to be moved to `env`. I actually think it's a feature to have a warning here - most likely something that was a list before, wasn't supposed to be passed as an environment variable.

Looking at the example made in this PR and here:

> if merged revert most changes in https://github.com/NixOS/nixpkgs/pull/217206

... I can't help myself thinking that all those `NIX_` environment variables are just not supposed to be used like that. Imho, the "proper" solution, even if we wanted to use those environment variables, would be to have derivation arguments which are passed to some setup hook, which in turn sets those environment variables. This way, we could encode all kinds of knowledge in those setup hooks, e.g. how to concatenate the lists, which separator to use etc.

I conclude: We shouldn't do this, thus closing. Please re-open, if you disagree.
