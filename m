From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proj.x86_64-darwin build failing
Date: Tue, 09 Nov 2021 14:22:23 +0000
Message-ID: <142875.c964196902@nixpkgs.nixlore.dev>
In-Reply-To: <142875@nixpkgs.nixlore.dev>
References: <142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142875#issuecomment-964196902
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this and it's because of a hardcoded assumption on the number of allowed open file descriptors on Linux AFAICT. On macOS the limit used to be 256 instead of Linux's 1024, don't know whether that changed.
