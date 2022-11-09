From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon-spice-updater: No module named 'cinnamon'
Date: Wed, 09 Nov 2022 15:45:28 +0000
Message-ID: <200397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200397
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

To reproduce, here is an example:

```
$ cinnamon-spice-updater --update-all
Cinnamon updates failed: No module named 'cinnamon'
```
The related code is at https://github.com/linuxmint/cinnamon/blob/5.4.12/files/usr/bin/cinnamon-spice-updater#L30-L40

### Additional context

Some nice to have:

As https://github.com/linuxmint/cinnamon/pull/11244#issuecomment-1305855783 suggested [`python3/cinnamon`](https://github.com/linuxmint/cinnamon/tree/5.4.12/python3/cinnamon) should be something that can be accessible by everything and we are likely going to put our "config.py.in" there and next we are going to import `cinnamon` in basically every file.

Adding `$out/${python3.sitePackages}` to `PYTHONPATH` in `gappsWrapperArgs` is probably not a good idea since this is a desktop shell package you will end up having this variable everywhere, I imagine a treewide `patchPythonScript` will be likely needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200397
