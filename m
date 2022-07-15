From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: systemd hardening too restrictive
Date: Fri, 15 Jul 2022 15:30:31 +0000
Message-ID: <181573.c1185656832@nixpkgs.nixlore.dev>
In-Reply-To: <181573@nixpkgs.nixlore.dev>
References: <181573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181573#issuecomment-1185656832
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse also noted problems with makefile workflows in #163030 that I have been able to reproduce.

I am sorry I did not catch this when making the changes originally.  My usecase was running binaries on uncommon targets (e.g. `thumbv7em-none-eabi`) connected over USB; and I only had light testing for other usecases.  I have since added a makefile test to the runner I use for testing package/module updates and will add a coverage workflow now too.

I am ok with removing the `SystemCallFilter` harderning entirely, or making it more permissive.  I only added this because at the time I thought it would be a sane default for majority of applications.  I would prefer we keep _some_ hardening.  Most people probably do not want a CI process to change the clock, hostname, or reboot the system entirely.

I have been working on this in the background since @aanderse reported issues; this is what I have come up with so far, I have not tested it with `cargo-tarpaulin` yet (will do that later this weekend); but it does allow `make` and debug related tools such as `strace` to function.

```nix
{
  SystemCallFilter = [
    "~@capset"
    "~@clock"
    "~@cpu-emulation"
    "~@module"
    "~@mount"
    "~@obsolete"
    "~@raw-io"
    "~@reboot"
    "~@setdomainname"
    "~@sethostname"
  ];
  # Prevents "GC Warning: Couldn't read /proc/stat" when running nix
  ProcSubset = "all";
}
```

In addition to `SystemCallFilter` changes `ProcSubset` should also be changed to `"all"` so that nix does not emit warnings when running.
