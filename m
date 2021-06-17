From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Thu, 17 Jun 2021 16:30:15 +0000
Message-ID: <119200.r686542129@nixpkgs.nixlore.dev>
In-Reply-To: <119200@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#pullrequestreview-686542129
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Behaviour-wise LGTM! Code-wise too but didn't think about the edge cases (mutable, preferNixConfig) that I didn't use too much. Also fixed the flake-issue I had (expectedly).

Tests failed though (rebased to nixos-unstable-small):
```
vm-test-run-mattermost> Fatal Python error: could not acquire lock for <_io.BufferedWriter name='<stderr>'> at interpreter shutdown, possibly due to daemon threads
vm-test-run-mattermost> Python runtime state: finalizing (tstate=0x434840)
vm-test-run-mattermost> Thread 0x00007ffff5177640 (most recent call first):
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 807 in process_serial_output
vm-test-run-mattermost> Thread 0x00007ffff5978640 (most recent call first):
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 807 in process_serial_output
vm-test-run-mattermost> Thread 0x00007ffff6179640 (most recent call first):
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 99 in eprint
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 184 in log_serial
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 342 in log_serial
vm-test-run-mattermost>   File "/nix/store/hpsyw7zpjwq9g756kq6xk5k0xbdr8xzn-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 811 in process_serial_output
vm-test-run-mattermost> Current thread 0x00007ffff784af80 (most recent call first):
vm-test-run-mattermost> <no Python frame>
vm-test-run-mattermost> /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 1280:     7 Aborted                 (core dumped) LOGFILE=/dev/null tests='exec(os.environ["testScript"])' /nix/store/ichqla4xnx2fh9x7jfwxp9g64kldmaa1-nixos-test-driver-mattermost/bin/nixos-test-driver
```
EDIT: they worked later, maybe flaky, maybe I rebased master idk
