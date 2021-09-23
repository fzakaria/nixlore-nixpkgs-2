From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 17:06:57 +0000
Message-ID: <139182.c925998113@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-925998113
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm okay, trying this shows that it does actually work on my machine, but only after manually `nixos-rebuild switch`ing; it still won't apply automatically at boot. Your monitoring command shed some light on the source of the problem, it emitted

```console
systemd-sysctl[736]: Couldn't write '0' to 'dev/i915/perf_stream_paranoid', ignoring: No such file or directory
```

while booting. But, I'm still not sure exactly how to resolve that
