From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Mon, 09 Jan 2023 12:20:41 +0000
Message-ID: <209055.c1375546748@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#issuecomment-1375546748
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm okay with this PR minus the three lines I suggest deleting below. They defeat an important sanity check in `stdenv`. Do we really need to nuke the references?

Yes, we have to do it: `libgcc_s.so.1` is linked against bootstrap `glibc` (as in, different `glibc` than the one we just built). It's usually a `bootstrapTools` `glibc`.

If we don't remove references then `stdenv` will still directly refer `bootstrapTools` and fail at reference check. What is worse: final `stdenv` will then have 2 `glibc` versions in it's closure (and `RUNPATH`s): one for just built `glibc` and another - for `libgcc_s.so.1` right within `/lib` directory of just built `glibc`. Loading such a `libgcc_s.so.1` would be unsafe as it would try to pull in libraries of second `glibc` into an address space.

Currently (where we copy `libgcc_s.so.1` from `bootstrapTools`) it happens to work because we already nuked references at `bootstrapTools` tarball creation time.

Ideal solution would be to get rid of `libgcc_s.so.1` copy. I'd like to do it at some point as well, but I don't have concrete picture how it would look like.
