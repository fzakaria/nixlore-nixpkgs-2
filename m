From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Wed, 25 Oct 2023 16:46:51 +0000
Message-ID: <249947.c1779672473@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1779672473
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` OfBorg says `opencolorio-2.3.0` fails because it tries to fetch [DLTcollab/sse2neon](https://github.com/DLTcollab/sse2neon) via [CMake `FetchContent`](https://github.com/AcademySoftwareFoundation/OpenColorIO/blob/8add374dade5a7e3ee802269b71e1c0b75f8b8f0/share/cmake/modules/install/Installsse2neon.cmake#L14-L20). Either fetch & link it in a way that CMake is happy with it or possibly disable it with [`-DOCIO_USE_SSE2NEON=OFF`](https://github.com/AcademySoftwareFoundation/OpenColorIO/commit/caa20dd1962f0d659a9214ac28815a1b904d4118#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR270-R274) (untested).
