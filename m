From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphene-hardened-malloc: 2 -> 6
Date: Tue, 09 Mar 2021 22:04:36 +0000
Message-ID: <115546.c794518660@nixpkgs.nixlore.dev>
In-Reply-To: <115546@nixpkgs.nixlore.dev>
References: <115546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115546#issuecomment-794518660
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think, should consider patching that explicit-linking out in the main package too - the `installCheckPhase` also expects a naive c executable which it then `LD_PRELOAD`s at runtime, in the process attempting to test our `preload-hardened-malloc` wrapper script. Explicitly linking the test binary kinda nullifies the effectiveness of that.
