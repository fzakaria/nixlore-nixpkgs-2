From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: fix wrapper shebang when cross-compiling
Date: Mon, 05 Oct 2020 17:09:03 +0000
Message-ID: <99532.c703765557@nixpkgs.nixlore.dev>
In-Reply-To: <99532@nixpkgs.nixlore.dev>
References: <99532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99532#issuecomment-703765557
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `runtimeShell` runs on the host platform for a given package set. When `makeWrapper` is a `nativeBuildInput`, its host platform is `bmon`'s build platform. You can verify this by evaluating `pkgsCross.<platform>.buildPackages.runtimeShell`.

The only way I can see to make it work as a `nativeBuildInput` is to use `shell = pkgs.targetPackages.runtimeShell`. On the other hand, that would break it if it was used as a `buildInput`.

This is not the first time this fix has been needed: https://github.com/NixOS/nixpkgs/pull/58305
