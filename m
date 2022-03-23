From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 04:29:21 +0000
Message-ID: <165355.c1075903159@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075903159
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to Graham's analysis. If the firmware is compromised, there are many way easier and more powerful ways to compromise userspace than to futz with RNG init in the hopes that you have a better chance of predicting some early random bytes (prior to other system activity contributing more entropy and scrambling the state again). Doubly so if both TRUST_CPU and TRUST_BOOTLOADER are enabled, because now you need many different parties to have colluded and somehow kept it perfectly secret all these years.

Folks who have "I don't trust the hardware or firmware I run on" in their threat model can recompile their kernel if they feel that strongly about it. But should also reexamine their threat model, because really boot randomness is the least of anyone's worries if that's the starting point.
