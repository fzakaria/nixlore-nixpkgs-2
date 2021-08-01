From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Sun, 01 Aug 2021 17:35:38 +0000
Message-ID: <132206.c890559386@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-890559386
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@artturin patchelf seems to cause issues with `tccd`. I'm hitting this issue: https://github.com/vercel/pkg/issues/321. I've tried to get around patching the binary by adding all dependencies to the `LD_LIBRARY_PATH` of the wrapper, but this results in weird glibc errors. So I currently assume to package tccd we need a hack like [this one](https://github.com/NixOS/nixpkgs/pull/48193/files#diff-329ce6280c48eac47275b02077a2fc62R25).

I wonder this hack can be avoided by building everything from source.
