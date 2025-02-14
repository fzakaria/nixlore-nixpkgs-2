From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: o3de
Date: Fri, 14 Feb 2025 08:50:14 +0000
Message-ID: <255307.c2658638051@nixpkgs.nixlore.dev>
In-Reply-To: <255307@nixpkgs.nixlore.dev>
References: <255307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255307#issuecomment-2658638051
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ulrick28 I don't use NixOS anymore, and I am also not an expert in this topic - so apologies if my points are not that strong or convincing. I use Guix, which is related to Nix, but has diverged in some aspect. In Guix, we have the option to pick a commit  outside of the pulled channel, something like:

```console
# This snippet and commit is made-up
$ guix time-machine \
 --branch=v1.3.0 \
 --commit=ae54bg \
 -- shell o3de-engine \
 --pure
```
So, in a way, I can have access to multiple version of a package expression, that may have pointed to an older version of the same application in an purely isolated environment. I could also run this in a container using:

```console
# Also a made-up snippet
$ guix time-machine \
 --commit=be5yt2 \
 -- shell o3de-engine \
 -CPW
```

If I wanted to, I can also point to my personal Guix channel:

```console
$ guix time-machine \
 --url=$HOME/Desktop/o3de-engine \ # or https://github.com/some-user/o3de-engine
 -- shell o3de-engine
```

Benefits include:
- ephemeral shells with varying levels of isolation (pure, container, vm)
- time-travel to older, newer or forked versions
- caching of builds in the store with it's own unique hash
- no residual files left behind in the `/bin`, `/usr/bin` or `/etc` file
- reduced re-build time (with modularization), as the other components are cached in store
- custom package build can be deal with package transformations

Nix also has it's own command-equivalent to what I have mentioned, which I cannot recall right now.
