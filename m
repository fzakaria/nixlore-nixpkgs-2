From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Thu, 27 Oct 2022 00:33:31 +0000
Message-ID: <194670.c1292811144@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#issuecomment-1292811144
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a new problem - maybe or maybe not related to compile failures - `/proc/cpuinfo` is read unconditionally for architecture feature detection. You turn this off by specifying `-DTARGET_ARCHITECTURE=xyz` up front. However, `-DTARGET_ARCHITECTURE=generic` seems like the best choice and that causes the vendored v8 not to compile.

edit: see https://github.com/arangodb/arangodb/commit/cc860c333c7f0c1aed9a2179e3e8b926d92b6df4
