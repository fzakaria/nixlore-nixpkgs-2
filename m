From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] p11-kit: fix static build
Date: Tue, 23 Nov 2021 19:59:57 +0000
Message-ID: <147171.c977103582@nixpkgs.nixlore.dev>
In-Reply-To: <147171@nixpkgs.nixlore.dev>
References: <147171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147171#issuecomment-977103582
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for breaking these out into smaller PRs.

My understanding is that [it doesn't make sense to build p11-kit statically](https://github.com/p11-glue/p11-kit/issues/355#issuecomment-778777141).  Am I misunderstanding?

I've been working on a bunch of static stuff recently, with some overlap with your work.  From what I've found, Meson projects that are explicitly calling `shared_library` are doing that for a reason (libglvnd is another example that doesn't make sense to build statically).

So unless there's something I'm missing, I think a better path forward would be to disable p11-kit support in packages that optionally use it.  I have a [patch to do this for gnutls](https://spectrum-os.org/git/nixpkgs/commit/?h=rootfs&id=66e75d0187318a8d0c9c3455c8c76307b1a5c403) I could submit.
