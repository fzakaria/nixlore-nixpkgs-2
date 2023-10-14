From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.05] buildFHSEnv: add multiArch flag
Date: Sat, 14 Oct 2023 10:52:19 +0000
Message-ID: <261025.c1762816936@nixpkgs.nixlore.dev>
In-Reply-To: <261025@nixpkgs.nixlore.dev>
References: <261025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261025#issuecomment-1762816936
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  8 packages failed to build:

I tested them on the base branch and found:

*   ciscoPacketTracer7 - uses requireFile (build skipped)
*   ciscoPacketTracer8 - uses requireFile (build skipped)
*   clonehero - error: cannot download clonehero-linux.tar.gz from any mirror
*   flexoptix-app - error: cannot download flexoptix-app-5.16.0-latest.AppImage from any mirror
*   houdini - uses requireFile (build skipped)
*   pdfstudioviewer - error: hash mismatch in fixed-output derivation
*   pureref - uses requireFile (build skipped)
*   radicle-upstream - auto-patchelf: 1 dependencies could not be satisfied

So none of them are regressions due to this PR.
