From: "marysaka" <marysaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.489 -> 1.1.643
Date: Sat, 25 Feb 2023 11:20:55 +0000
Message-ID: <216988.c1445059168@nixpkgs.nixlore.dev>
In-Reply-To: <216988@nixpkgs.nixlore.dev>
References: <216988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216988#issuecomment-1445059168
X-GitHub-Login: marysaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks.
> 
> I think the patch should stay though. If it fails to apply I'd like to know why. With a substitute in place it could just automatically work when there's changes but I think it's best to confirm that. This file hasn't changed very often for the updates I've kept track of so I don't think it requires much manual effort

The patch isn't needed anymore as of https://github.com/Ryujinx/Ryujinx/pull/4460 and you should pass ``FORCE_EXTERNAL_BASE_DIR`` in ``ExtraDefineConstants``.

Meaning that: https://github.com/NixOS/nixpkgs/blob/15c057509980369c5458e6a9ea04c34490bcff86/pkgs/applications/emulators/ryujinx/default.nix#L91 should be changed to:

```nix
  "/p:ExtraDefineConstants=DISABLE_UPDATER%2CFORCE_EXTERNAL_BASE_DIR"
```

Update: Actually found an issue, this should be fixed by https://github.com/Ryujinx/Ryujinx/commit/e691622f0a118d550a7891896e40b0d9ab39fb60 (1.1.642)
