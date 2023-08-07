From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [next] libgit2_1_6: init at 1.6.4
Date: Mon, 07 Aug 2023 14:18:41 +0000
Message-ID: <247408.c1667949646@nixpkgs.nixlore.dev>
In-Reply-To: <247408@nixpkgs.nixlore.dev>
References: <247408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247408#issuecomment-1667949646
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gql still fails on [*-darwin](https://hydra.nixos.org/build/230434487) but that probably won't get helped by libgit2 changes (instead, the Security framework should be provided)

It requires the Security framework when used with libgit2 1.7 because it is falling back to the vendored version of libgit2 and is not using the libgit2 dependency at all: https://github.com/NixOS/nixpkgs/pull/247398#issuecomment-1666624298. This patch fixes it on darwin as shown by ofborg.

> Same with all the other packages in this PR as well, so I assume this PR won't be needed anymore.

Same for `gex`, which was already fixed by adding the Security framework, but this is a better fix because the libgit2 dependency actually does something

The same applies to nix-init. The package already builds, but was not linking to libgit2, and downgrading libgit2 fixes the linking issue.

pygit2 is already using libgit2 1.6, I just lifted the override to top level

I will remove jami since that seems to be caused by a libgit2 bug that has been patched now
