From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 04 Mar 2024 14:49:40 +0000
Message-ID: <190129.c1976754984@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1976754984
X-GitHub-Login: omajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we'll probably need to maintain a separate 1xx build and then use that for 2xx, 3xx and so on.

Upstream is thinking that they should be all part of the same build. That is, you build a source tree and you get N.0.1xx + N.0.2xx and N.0.3xx.

> This means builds for 2xx, 3xx and so on will likely be quite long as we'll need to source-build 2 SDK bands.

Only the 1xx branch will build the runtime, and the 2xx and 3xx builds are supposed to re-use that. That also means that 2xx and 3xx builds will be shorter because they build less. In other words, building the 3 SDKs should take around twice as long as building the single SDK rather than thrice as long.

> We probably also need to decide how far we'll source build (e.g. if 8.0.106 is out, will we do 8.0.101 -> 8.0.102 -> ... -> 8.0.106 or will we build 8.0.106 directly bootstrapping from MSFT distributed one?)

Hopefully you can re-use your 8.0.105 builds? It's often possible to skip some intermediate builds. I recently used 7.0.113 to build 7.0.115, but could not use 7.0.113 to build 7.0.116 directly.
