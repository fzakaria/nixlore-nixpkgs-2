From: "0xACE" <0xACE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-rebuild switch silently fails when out of RAM
Date: Sat, 21 Aug 2021 06:45:13 +0000
Message-ID: <135033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135033
X-GitHub-Login: 0xACE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running on a low RAM machine (e.g. 1GB RAM)
```
# nix-rebuild switch
```
The program may silently die leaving the user to believe the operation finished correctly.

This problem was difficult to debug as I believed the `nix-rebuild switch` was running as expected.

I would recommend there is a message or something that indicates failure. As the current method of detection is `sudo dmesg`

It seems like RAM usage is a problem in more than one place:
```
$ command time -v nix-instantiate '<nixpkgs/nixos>' -A system
...
Maximum resident set size (kbytes): 1126000
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135033
