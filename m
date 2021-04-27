From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: build poppler with NSS to enable PDF signing
Date: Tue, 27 Apr 2021 20:26:54 +0000
Message-ID: <120928.c827907081@nixpkgs.nixlore.dev>
In-Reply-To: <120928@nixpkgs.nixlore.dev>
References: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928#issuecomment-827907081
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://invent.kde.org/graphics/okular/-/merge_requests/296/, it seems to utilise library functions. Interestingly, the compile time `check_cxx_source_compiles` CMake check for the flag `HAVE_POPPLER_SIGNING` succeeds even without NSS, as it only checks against poppler features. But without NSS the certificate selection settings are missing.
