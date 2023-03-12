From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sun, 12 Mar 2023 10:25:18 +0000
Message-ID: <220442.c1465152177@nixpkgs.nixlore.dev>
In-Reply-To: <220442@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#issuecomment-1465152177
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau's comment about wrappers made us look deeper into the wrapper infra, and it seems that just setting `libdir` on avrlibc makes the wrappers do the right thing without further config or need for avr-specific cases in the wrappers. gcc will fill in all necessary -L arguments with just the one correct -B given too, so neither bintools-wrapper nor cc-wrapper need avr-specific handling.
