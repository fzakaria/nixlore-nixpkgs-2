From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: unstable-2022-06-06 -> unstable-2022-11-08
Date: Thu, 23 Feb 2023 16:28:10 +0000
Message-ID: <185611.c1442073243@nixpkgs.nixlore.dev>
In-Reply-To: <185611@nixpkgs.nixlore.dev>
References: <185611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185611#issuecomment-1442073243
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing:
- `nix build -f . motd` builds ok
- `./result/bin/motd` shows something sensible:
```
Logged as:          temmie@wattle
OS:                 NixOS
IP addresses:       <redacted>
Public IP address:  <redacted>
Uptime:             2 days, 12 hours, 33 minutes
Memory:             RAM - 6.3G used, 526M available             / 7.4G
                    [================================================]
                    Swap - 813M used, 7.2G available            / 8.0G
                    [================================================]
Disk space:         rpool/ephemeral/nixos (…)                    / 50G
                    [================================================]
                    nvme0n1p1 (/mnt/efi) - 441M used, 56M free  / 496M
                    [================================================]
                    rpool/ds1/ROOT/manjaro (…                   / 115G
                    [================================================]
                    rpool/ds1/ROOT/nixos (…pe                    / 96G
                    [================================================]
Services:           ▲ Docker
Docker:             no containers
Tmux sessions:      drop (2 windows)               Tue Feb 21 15:06:37
```
- `BASE_DIR=./result/lib CONFIG_PATH=./result/lib/config.sh result/lib/modules/31-temperatures` (testing the new temperature module) fails with `result/lib/modules/31-temperatures: line 7: sensors: command not found`

Last one seems to be because that file is just a script. `lm_sensors` isn't a build-time dependency; the 31-temperatures shell script needs the `sensors` invocation replaced, probably similar to what's done with `uptime`:
```
    substituteInPlace modules/20-uptime \
      --replace "uptime -p" "${procps}/bin/uptime -p"
```
i think the same applies to the other buildInputs
