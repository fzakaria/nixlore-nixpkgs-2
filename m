From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Fri, 14 May 2021 21:41:52 +0000
Message-ID: <122998.c841517599@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-841517599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very cool that you tried ! I had tried too but I kept running into runtime issues and reading the tracker/gitter, seems like I was not alone. Sadly seems like this hit me again.
```
(ins)➜ results/neovide/bin/neovide
Ignored client type property: "methods"
Ignored client type property: "attributes"
MESA-INTEL: warning: Performance support disabled, consider sysctl dev.i915.perf_stream_paranoid=0
thread 'main' panicked at 'Could not create surface', src/renderer/rendered_window.rs:40:6
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
.cache/nixpkgs-review/pr-122998-2 via ❄️  IMPURE (review-shell) took 11s 
(ins)❯ sysctl -w dev.i915.perf_stream_paranoid=0
sysctl: permission denied on key "dev.i915.perf_stream_paranoid"
.cache/nixpkgs-review/pr-122998-2 via ❄️  IMPURE (review-shell) 
(ins)❯ sudo sysctl -w dev.i915.perf_stream_paranoid=0
[sudo] password for teto: 
dev.i915.perf_stream_paranoid = 0
.cache/nixpkgs-review/pr-122998-2 via ❄️  IMPURE (review-shell) 
(ins)➜ results/neovide/bin/neovide
Ignored client type property: "methods"
Ignored client type property: "attributes"
thread 'main' panicked at 'Could not create surface', src/renderer/rendered_window.rs:40:6
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
