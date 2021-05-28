From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whipper is broken on nixos-unstable
Date: Fri, 28 May 2021 10:54:12 +0000
Message-ID: <124745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124745
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`whipper cd info` throws an error when attempting to generate the musicbrainz disc id:
```
Traceback (most recent call last):
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/bin/.whipper-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/lib/python3.8/site-packages/whipper/command/main.py", line 56, in main
    ret = cmd.do()
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/lib/python3.8/site-packages/whipper/command/basecommand.py", line 141, in do
    return self.cmd.do()
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/lib/python3.8/site-packages/whipper/command/basecommand.py", line 141, in do
    return self.cmd.do()
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/lib/python3.8/site-packages/whipper/command/cd.py", line 116, in do
    self.mbdiscid = self.ittoc.getMusicBrainzDiscId()
  File "/nix/store/gpi71wal8fckk9i35islgjibx42ksi0p-whipper-0.10.0/lib/python3.8/site-packages/whipper/image/table.py", line 368, in getMusicBrainzDiscId
    from discid import put
ModuleNotFoundError: No module named 'discid'
```
**Notify maintainers**
@bjornfor recently updated the package in #123387
@emilazy listed as maintainer

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: whipper
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124745
