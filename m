From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Sun, 20 Sep 2020 15:06:44 +0000
Message-ID: <98094.c695797574@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-695797574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably wouldn't be that bad if we could resurrect the separate `lib` output which had to be removed in 246 due to https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-672782305.

We could probably end up patching some of the paths leading to the circular dependency to instead refer to something more mutable, maybe in `/run/current-system`, but I'm not sure if this might break during generation switching or systemd-in-initramfs scenarios and currently lack the time to think through this. Help welcome :-)
