From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: make error message agree with code
Date: Sun, 18 Jun 2023 22:23:03 +0000
Message-ID: <238484.r1485212480@nixpkgs.nixlore.dev>
In-Reply-To: <238484@nixpkgs.nixlore.dev>
References: <238484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238484#pullrequestreview-1485212480
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this message is actually correct in a sense—that is the code you'd use at the call site and the hook (which goes in `nativeBuildInputs`) comes from the previous set.

What should be changed to be totally accurate (but it doesn't matter for any practical case I can think of), is the `if`— it should be `!(stdenv.hostPlatform.canExecute stdenv.targetPlatform)` and it should use `pkgs`, not `buildPackages`.
