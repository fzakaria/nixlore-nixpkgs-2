From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config-native --libs --link-shared fails because it can't find libLLVM-9.so
Date: Tue, 04 Jan 2022 10:22:09 +0000
Message-ID: <127505.c1004687050@nixpkgs.nixlore.dev>
In-Reply-To: <127505@nixpkgs.nixlore.dev>
References: <127505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127505#issuecomment-1004687050
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in <https://github.com/NixOS/nixpkgs/pull/152944>. As it turns out `llvm-config` doesn't check if the files exist, but relies on two preprocessor macros to know if they are available (see <https://github.com/NixOS/nixpkgs/pull/152944#issuecomment-1004101524>). To fix this we needed to repass some (cross) configuration flags to the native build.
