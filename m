From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 18:08:58 +0000
Message-ID: <139182.c926040775@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-926040775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if this is an upstream issue and can't be fixed on our side then at least this should work
```nix
networking.localCommands = ''
  ${pkgs.procps}/bin/sysctl -w dev.i915.perf_stream_paranoid=0
'';
```
