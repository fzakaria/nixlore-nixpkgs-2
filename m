From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 17:56:21 +0000
Message-ID: <139182.c926032102@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-926032102
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```repeat 10000 { cat /proc/sys/dev/i915/ }``` run this in zsh and rebuild and then check the output to check if the file disappears at some point

sadly inotifywait does not work on /proc files therefore we cant use this command
`$(nix-build '<nixos>' -A inotify-tools)/bin/inotifywait -m /proc/sys/vm/swappiness`
