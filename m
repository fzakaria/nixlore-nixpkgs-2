From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Tue, 18 Jan 2022 21:10:08 +0000
Message-ID: <155091.c1015836327@nixpkgs.nixlore.dev>
In-Reply-To: <155091@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#issuecomment-1015836327
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yuzu should use the external SDL by default (which it does in this case, but fails to compile it). The external SDL bundled with pineapple differs from the submodule included by yuzu, though I can’t pin down what exactly is causing the build to fail, because many files are simply missing or have different permissions (executable flag set). I’ll try to look into this more in the next days and bring this to the attention of pineapple.

For the time being, I think only updating mainline should be okay. After SDL gets updated to 2.0.18 in nixpkgs, the best solution is to use this instead of the external by passing `-DYUZU_USE_EXTERNAL_SDL=OFF`. However, I’m not sure if this will be viable if upstream often requires a  recent SDL version that takes a long time to be available in nixpkgs.
