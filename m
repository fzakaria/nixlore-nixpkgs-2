From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Sat, 15 Apr 2023 05:59:25 +0000
Message-ID: <225846.c1509550924@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1509550924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this PR does not address auto-patchelf errors, though they were introduced by the PR with gcc bootstrapping changes.  Packages not built on Hydra get easily missed.  Individual packages are easy to fix (e.g. see ab1cc58b5cf8), but maybe we should have a generic fix for `autoPatchelfHook` instead.
