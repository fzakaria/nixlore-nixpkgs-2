From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Tue, 21 Jun 2022 13:44:16 +0000
Message-ID: <178291.c1161769691@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1161769691
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This changes behaviour (no more headers placed directly in `$out/include`, and the option doesn't even have an effect on vtk 8.x and 7.x), and may break rtabmap. cc @ckiee

Yes, it reverts the behavior of `vtk_7`, `vtk_8` and `vtk` back to its state from before four months ago. Indeed, `VTK_VERSIONED_INSTALL` is only supported by `vtk_9`, but, maybe, in conjunction with switch to it (#178367) it should be satisfactory? I'm not sure how apps are supposed to depend on this behaviour if they unless they don't use cmake and already rely on VTK_VERSIONED_INSTALL (e.g., I saw it's enabled in archlinux).
