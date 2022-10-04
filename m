From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 05:30:21 +0000
Message-ID: <194310.r1129316330@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#pullrequestreview-1129316330
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very cool and it does stuff I didn't know about :)

1. This built and ran fine on my x86_64 NixOS master, and I didn't see CA issues with either  `-ff` or `-chrome`.

2. I didn't notice anything wrong in `default.nix`, but someone else should take a look.

3. Shell completions (I tested zsh) seem to be missing for `curl-impersonate-ff` and `curl-impersonate-chrome`, but they don't seem important enough to block this.

4. The update script did not work for me on NixOS master:
```
nixpkgs/pkgs/tools/networking/curl-impersonate# ./update.py
Traceback (most recent call last):
  File "/home/at/trash/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 86, in <module>
    pkgpath = findpath(attr)
  File "/home/at/trash/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 35, in findpath
    path = json.loads(subprocess.run(
  File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/subprocess.py", line 524, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command', 'eval', '--json', '.#curl-impersonate.meta.position']' returned non-zero exit status 1.
```
