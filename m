From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Mon, 04 Jan 2021 13:11:26 +0000
Message-ID: <108032.c753966414@nixpkgs.nixlore.dev>
In-Reply-To: <108032@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#issuecomment-753966414
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this remove the ability to enable certain dependencies dynamically at runtime, which is (I assume) the whole point of systemd's use of `dlopen`?

We can't really "discover" them at runtime with NixOS anyways, cause there's common path the linker looks in.
We also don't know which compilation unit dlopen call ends up in, and patching RUNPATHs with a once-determined list will break as soon as upstream moves things around, or uses functionality in more places.

> Also, all this grep magic seems hard to maintain. Wouldn't it be simpler to use a regular patch?

We could switch to coccinelle in a follow-up to do the patching as proposed in https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550741933, to make the patching part a bit less messy, but we need the grep magic to notice *new dlopen* calls that have been introduced (like [libfido2 recently](https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550486412)).

The nixpkgs code now explicitly fails if we didn't yet decide what to do with a new dlopen dependency, which is a good thing - there's no sudden breakages if upstream decides to make another (previously mandatory) dependency optional (like it happened with libpcre2).

> For instance, the libxkbcommon dependency sounds like something we might want to enable on a X11 system.

Making this overridable was discussed in https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550501341, but left out for now. We could expose this somehow, and graphical systems could possibly pass in another `systemd.package`.
