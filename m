From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos rebuild fails with "No space left on device"
Date: Wed, 13 Oct 2021 20:45:10 +0000
Message-ID: <141417.c942706579@nixpkgs.nixlore.dev>
In-Reply-To: <141417@nixpkgs.nixlore.dev>
References: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417#issuecomment-942706579
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli not sure which one of these options is hardlinking?

 `nix show-config`
```
allow-import-from-derivation = true
allow-new-privileges = false
allow-unsafe-native-code-during-evaluation = false
allowed-impure-host-deps =
allowed-uris =
allowed-users = *
auto-optimise-store = false
build-hook = /nix/store/rphxpqbsxgmykf8nyyr0pqi53nm78xa5-nix-2.3.15/libexec/nix/build-remote
build-poll-interval = 5
build-users-group = nixbld
builders =
builders-use-substitutes = false
compress-build-log = true
connect-timeout = 0
cores = 0
diff-hook =
download-attempts = 5
enforce-determinism = true
extra-platforms = i686-linux
extra-sandbox-paths =
extra-substituters =
fallback = false
filter-syscalls = true
fsync-metadata = true
gc-check-reachability = false
gc-reserved-space = 8388608
hashed-mirrors = http://tarballs.nixos.org/
http-connections = 25
http2 = true
impersonate-linux-26 = false
keep-build-log = true
keep-derivations = true
keep-env-derivations = false
keep-failed = false
keep-going = false
keep-outputs = false
log-lines = 10
max-build-log-size = 0
max-free = 18446744073709551615
max-jobs = 4
max-silent-time = 0
min-free = 0
min-free-check-interval = 5
narinfo-cache-negative-ttl = 3600
narinfo-cache-positive-ttl = 2592000
netrc-file = /etc/nix/netrc
plugin-files =
post-build-hook =
pre-build-hook =
print-missing = true
pure-eval = false
repeat = 0
require-sigs = true
restrict-eval = false
run-diff-hook = false
sandbox = true
sandbox-build-dir = /build
sandbox-dev-shm-size = 50%
sandbox-fallback = false
sandbox-paths = /bin/sh=/nix/store/5p4jga61v4mg9pdrglj2hj76y5rbz02k-busybox-static-x86_64-unknown-linux-musl-1.32.1/bin/busybox
secret-key-files =
show-trace = false
stalled-download-timeout = 300
store = auto
substitute = true
substituters = https://zeratax.cachix.org https://cache.nixos.org/ https://cache.nixos.org/
sync-before-registering = false
system = x86_64-linux
system-features = benchmark big-parallel kvm nixos-test
tarball-ttl = 3600
timeout = 0
trace-function-calls = false
trusted-public-keys = zeratax.cachix.org-1:Feny9gniLV/A1Ihf6RIXynBiJPOQBrNcCe2RaaPBT8Y= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
trusted-substituters =
trusted-users = root
use-case-hack = false
use-sqlite-wal = true
user-agent-suffix =
```
but I checked and there was nothing over 2gb.
```console
$    Size  Used Avail Use% Mounted on
devtmpfs             393M     0  393M   0% /dev
tmpfs                3.9G     0  3.9G   0% /dev/shm
tmpfs                2.0G  6.6M  2.0G   1% /run
tmpfs                3.9G  528K  3.9G   1% /run/wrappers
/dev/mapper/vg-root  222G  166G   57G  75% /
/dev/mapper/vg-root  222G  166G   57G  75% /nix
/dev/sda1            549M  111M  439M  21% /boot
/dev/mapper/vg-root  222G  166G   57G  75% /home
tmpfs                786M  112K  785M   1% /run/user/1000
```
After looking at @byrongibson script and I thought it might make sense to create a subvolume for `/nix` so I booted a live usbstick removed `/nix` completely and then installed everything to the new btrfs subvolume `/nix` which worked fine even from a live usbstick, so probably not a tmpfs size issue? and since then I haven't been able to replicate this, but i'll keep trying around.
