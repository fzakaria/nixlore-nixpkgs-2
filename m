From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Wed, 01 Dec 2021 03:55:12 +0000
Message-ID: <147964.c983261367@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-983261367
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in the logs, `Killed: 9`, is often a sign of a broken code signature. Skimming through #147260 I see a few places where unwrapped bintools (ie, cctools) are being used directly. Running `ld`, `strip`, or `install_name_tool` without the wrapped version will break the signature. It’s a bit of a guess, I’m waiting on a build to confirm.
