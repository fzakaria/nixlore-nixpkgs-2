From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 19 Jun 2022 02:29:06 +0000
Message-ID: <168787.c1159603250@nixpkgs.nixlore.dev>
In-Reply-To: <168787@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#issuecomment-1159603250
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT: Added more missing packages.  For some reason `hdparm` results are not appearing yet.**

Hello, I recently created a PR to also package hw-probe, however, decided to close it after realizing this one exists.

hw-probe is a bit of a prickly package because it looks for several tools that are assumed to be installed and are not explicitly declared as dependencies by the project.  For this reason I suggest testing using a command like the following:

```
sudo -E env PATH= $(nix-build --pure -A hw-probe)/bin/hw-probe -all -upload
```

Did a little testing and found most of the perl packages needed:

```
LWPProtocolHttps
HTTPMessage
HTTPDate
URI
```

hw-probe also needs the following if ran in a pure environment:

```
gnutar (omitting this will manifest in a failed tar invocation being silently ignored causing a more confusing error message)
xz (or gzip)
iproute2  (or inetutils - either ip or ifconfig is needed)
coreutils (ls, sort)
gnugrep (grep)
kmod (lsmod)
```

Here's the branch comparison (diff) from this PR branch that includes the above changes: https://github.com/rehno-lindeque/nixpkgs/compare/hw-probe-1.6.4...winny-:hw-probeIsolatedBuildFixup


Example probe using the above pure nix build incantation: https://linux-hardware.org/?probe=5f385cfbee
