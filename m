From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord's disable breaking updates script breaks if settings.json is invalid
Date: Wed, 14 Dec 2022 17:45:13 +0000
Message-ID: <206106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206106
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Discord's package has a script which disables breaking updates, by looking and modifying the settings.json file.
This script breaks if said `settings.json` exists but is empty (fails to load the JSON object)
For some reason all values in this file cleared to me and I encountered this issue.
(tested on NixOS 22.11 but the script hasn't changed in master)
### Steps To Reproduce
Steps to reproduce the behavior:
1. Exit discord
2. Truncate `~/.config/discord/settings.json`
3. Launch discord
4. Discord should not launch at all (silently, unless launched from a terminal)

### Expected behavior
`disable-breaking-updates.py` should handle the exception `json.decoder.JSONDecodeError` which arises from this issue.

### Screenshots
N/A

### Additional context
Some logs of when this happens:
```txt
Traceback (most recent call last):
  File "/nix/store/r1r4a5yjkmkjwl0lp0hn9s9fg6sz9c1j-disable-breaking-updates.py/bin/disable-breaking-updates.py", line 27, in <module>
    settings = json.load(settings_file)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/json/__init__.py", line 293, in load
    return loads(fp.read(),
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/json/decoder.py", line 355, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
### Notify maintainers

@devins2518 @Artturin @Infinidoge

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.20221130.596a8e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(rg): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

~ took 4s 
❯ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206106
