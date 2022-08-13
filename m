From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.Libsystem: add missing modulemaps
Date: Sat, 13 Aug 2022 00:12:22 +0000
Message-ID: <186251.c1213605428@nixpkgs.nixlore.dev>
In-Reply-To: <186251@nixpkgs.nixlore.dev>
References: <186251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186251#issuecomment-1213605428
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me at a high level, and I think it's better to change existing `libSystem` than introducing a new one. Let's not make the interface to darwin more complicated to save a rebuild, the cost of a rebuild is one and done, but the extra complexity will harm both maintainers and casual users for a long time going forward.

I have two high level questions which I'd like confirmation on, but if no one knows then I'm happy to go ahead based on my assumptions:
1. There's a couple of extra modulemaps here and there, for example `include/AppleArchive/module.modulemap`, 
`include/CommonCrypto/module.modulemap`, 
`include/EndpointSecurity/module.modulemap`, I see some are being copied, and some aren't. Since the logic is in sync with the headers, I assume those are already the correct set of `include/` subdirectories.
2. Did you confirm all the symbols declared in the module maps are defined in the libraries we are copying? I assume since we're copying the modulemaps that correspond to the headers we've already been copying and using everything is ok.
