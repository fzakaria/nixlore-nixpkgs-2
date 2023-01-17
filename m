From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: prepare for swift on darwin
Date: Tue, 17 Jan 2023 18:22:39 +0000
Message-ID: <204979.c1385844292@nixpkgs.nixlore.dev>
In-Reply-To: <204979@nixpkgs.nixlore.dev>
References: <204979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204979#issuecomment-1385844292
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have to wait for Swift to land on master, I believe.

Regarding the difference between our changes:
- Does AVFoundation enable something extra? It seemed to build without it, but maybe I missed some piece of functionality in testing.
- In my testing, `xcrun` was required for the build system to find Swift. Does the Swift-specific stuff build and work for you without it?
- I think it's important we don't pull in the Swift compiler as part of the closure, but just its `lib` output. Could you verify that's the case in your change?
