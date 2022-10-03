From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crosvm: 104.0 -> 107.1
Date: Mon, 03 Oct 2022 16:38:48 +0000
Message-ID: <193746.r1128703211@nixpkgs.nixlore.dev>
In-Reply-To: <193746@nixpkgs.nixlore.dev>
References: <193746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193746#pullrequestreview-1128703211
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works but only if I keep passing `--seccomp-log-failures`. Without it fails on x86_64:
```
[2022-10-03T18:36:28.237798106+02:00 INFO  devices::acpi] Listening on acpi_mc_group of acpi_event family
[2022-10-03T18:36:28.380173248+02:00 ERROR crosvm::crosvm::sys::unix] child xhci controller (pid 1889588) died: signo 17, status 31, code 3
[2022-10-03T18:36:28.380920135+02:00 ERROR devices::proxy] failed write to child device process xhci controller: failed to send packet: Broken pipe (os error 32)
[2022-10-03T18:36:28.381030180+02:00 ERROR devices::proxy] failed to read result of Shutdown from child device process xhci controller: tube was disconnected
[2022-10-03T18:36:28.446001964+02:00 INFO  crosvm] crosvm has exited normally
[2022-10-03T18:36:28.446516208+02:00 INFO  crosvm] exiting with success
```

Reviewed-by: astro <astro@users.noreply.github.com>
