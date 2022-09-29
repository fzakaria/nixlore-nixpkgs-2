From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 29 Sep 2022 16:48:10 +0000
Message-ID: <188322.c1262541365@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1262541365
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on my `aarch64-darwin` machine with SIP disabled, and the scripting addition doesn't seem to work. It throws the generic "failed to inject payload into Dock.app" error. When I attempt to run `mach_loader` by hand, it is immediately `SIGKILL`ed.

I'm _guessing_ that this is an upstream issue, since we're just downloading the prebuilt binaries for this architecture here.

I also think it might be worth installing the `yabai-load-sa` script on `aarch64-darwin`, even if it shouldn't be strictly necessary. That way users don't need to change their process depending on the architecture.
