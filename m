From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: expand the steaming pile of unsandboxable tests
Date: Thu, 16 Feb 2023 15:35:53 +0000
Message-ID: <211896.c1433282034@nixpkgs.nixlore.dev>
In-Reply-To: <211896@nixpkgs.nixlore.dev>
References: <211896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211896#issuecomment-1433282034
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just helped a user track down this issue, here's some data from the debugging, if it helps (I didn't come across this PR right away):
| `uname -r`        | Test failure appears |
|-------------------|----------------------|
| 5.15.91           | Always               |
| 5.15.0-60-generic | Never                |
| 5.15.86           | Never                |

Repro script
```bash
# Use a separate, temporary Nix store, so we can debug derivations that are already
# available in the main store
store="--store /tmp/store"
sudo rm -rf /tmp/store

# Fetch all build deps from the binary cache
drv="github:NixOS/nixpkgs/3954218cf613eba8e0dcefa9abe337d26bc48fd0#libuv"
nix print-dev-env $store $drv --substitute >/dev/null

# Build just the drv, without substitution
nix build --no-link --print-out-paths -L $store --no-substitute $drv

# Cleanup
sudo rm -rf /tmp/store
```
