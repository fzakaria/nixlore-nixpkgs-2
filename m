From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Mon, 19 Oct 2020 16:32:31 +0000
Message-ID: <98611.c712285481@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-712285481
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, but nix won’t download any artifacts from the lock file that are not
actually needed, so the most we are optimizing here is for code bloat in
the repository, and I think it’s not relevant to spend any time on that tbh.

On Fri, Oct 16, 2020 at 6:18 PM Marco Farrugia <notifications@github.com>
wrote:

> It's not relevant to this PR.
>
>
> https://docs.bazel.build/versions/master/guide.html#running-bazel-in-an-airgapped-environment
> suggests that bazel should only need
> https://github.com/bazelbuild/bazel/blob/master/WORKSPACE#L144-L308 to
> work airgapped.  We are doing something different than bazel build
> @additional_distfiles//:archives.tar that, if the docs are to be
> believed, are downloading a superset of the necessary files.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-710163718>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZV7FY37GUD7JM3MM53SLBW4PANCNFSM4RXYWHGQ>
> .
>
