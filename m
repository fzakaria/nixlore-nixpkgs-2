From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: init at 0.9.0
Date: Sat, 23 Sep 2023 12:53:45 +0000
Message-ID: <256892.c1732312169@nixpkgs.nixlore.dev>
In-Reply-To: <256892@nixpkgs.nixlore.dev>
References: <256892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256892#issuecomment-1732312169
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed they have an active PR for an official stable release, so we should probably wait until that is merged before merging this PR.

> This is the first stable release of composefs. Starting now, we
> guarantee a stable library ABI and a binary stable file format. The
> later means that any image build from an identical lcfs_node tree and
> identical write options, will produce a file that is binary identical
> to a later run even with a different version. The same is true for
> an mkcomposefs run with the same options.
>
> Major changes since 0.1.4:
>
> * All required overlayfs xattr changes are now upstream and the
>   corresponding image generation changes have been made in
>   composefs. This includes support for escaping overlayfs xattrs and
>   whiteouts for nested overlayfs mounts.
>
> * fs-verity built-in signature support was dropped in favour of
>   userspace signatures.
>
> * The erofs iamges now uses the new bloom filter for faster xattr
>    lookups. This is backward compatible and old erofs version still
>    work (sans the speedup).
>
> * Files can now be inlined in the erofs image to avoid overhead of
>   using redirections for small files.
>
> * There is a new API to regenerate a lcfs_node tree from a composefs
>   image file.
>
> * There is a new composefs-info tool that lets you dump info about
>   images, including what objects it refers to and which ones are
>   missing from a given basedir.
>
> * Various fixes, cleanups and new tests
>
> Signed-off-by: Alexander Larsson <alexl@redhat.com>
