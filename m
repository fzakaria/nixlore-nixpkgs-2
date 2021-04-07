From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-lnd-exporter: unstable-2020-12-04 -> unstable-2021-03-26, fix test
Date: Wed, 07 Apr 2021 15:07:03 +0000
Message-ID: <118630.c814991701@nixpkgs.nixlore.dev>
In-Reply-To: <118630@nixpkgs.nixlore.dev>
References: <118630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118630#issuecomment-814991701
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger thanks for reviewing this! The failure looks unrelated to the PR, the failing test is for apcupsd exporter. Also the problem doesn't seem to be the exporter itself but rather the (execution of?) the testing infrastructure:

```
apcupsd # Could not access KVM kernel module: Permission denied
apcupsd # qemu-system-x86_64: failed to initialize kvm: Permission denied
```

If other NixOS tests work fine for you, could this be caused by the exporters test creating huge amount of virtual machines at once? It should be possible to run just the `prometheus-lnd-exporter` test by `nix-build -A lnd prometheus-exporters.nix` or `nix-build -A nixosTests.prometheus-exporters.lnd`.
