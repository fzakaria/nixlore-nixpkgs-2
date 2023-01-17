From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Tue, 17 Jan 2023 15:00:42 +0000
Message-ID: <127902.c1385560368@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1385560368
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: It's LLVM6: https://github.com/NixOS/nixpkgs/blob/36699e98e417593eb7f90efd5ea87bc517caf413/pkgs/applications/editors/emacs/generic.nix#L63

@bestlem I tried 13 or 14 with the same error. 15 is not in Nixpkgs yet.

Here in Nixpkgs, we can have any version of clang we like (or even gcc if we feel like it) and theoretically any version of of the "SDK", as in Libsystem etc. and frameworks but we only have two packaged; only one for aarch64.

The actual problem probably isn't even caused by the compiler but using an older version somehow masks it. That old version doesn't support aarch64-darwin however.

Nix' emacs shouldn't crash any more than regular Emacs. If it does, that's a bug.
