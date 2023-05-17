From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Wed, 17 May 2023 19:33:52 +0000
Message-ID: <232471.c1551945035@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-1551945035
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but am a bit concerned since upstream buck2 authors use a specific nightly toolchain pinned to the date

This is probably because there can potentially be breaking changes between nightly versions, not that it only works with one specific date. Though, do note that `RUSTC_BOOTSTRAP` is very hacky and only works sometimes.

> Is there an alternative to that, or is it impossible?

The only alternative is to patch buck2 to be compatible with stable rust, which is probably not the easiest job.

> is there a method you recommend for how to use and configure it?

You can add this right above `meta`

```nix

passthru.updateScript = nix-update-script { };

```

> I should only pursue using fenix if I want to package buck2 outside of tree? Does "tree" refer to nixpkgs?

Yes & Yes. Fenix is an alternative to mozilla's rust overlay and will also require IFD (which isn't allowed) to be used in nixpkgs.
