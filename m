From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ansible-runner: 2.0.2 -> 2.0.3
Date: Sat, 06 Nov 2021 13:17:41 +0000
Message-ID: <144841.c962450584@nixpkgs.nixlore.dev>
In-Reply-To: <144841@nixpkgs.nixlore.dev>
References: <144841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144841#issuecomment-962450584
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get many _many_ test failures for `python38Packages.ansible-runner`, citing amongst other things:

```
Unhandled error:
 Traceback (most recent call last):
  File "/nix/store/rlzzry7366ihk1fv50pk92p0g7l2jzav-python3.8-ansible-2.9.27/lib/python3.8/site-packages/ansible/utils/path.py", line 90, in makedirs_safe
    os.makedirs(b_rpath, mode)
  File "/nix/store/8il5qnc86imjwjxvnqqaahdfvilmmd21-python3-3.8.12/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/8il5qnc86imjwjxvnqqaahdfvilmmd21-python3-3.8.12/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/8il5qnc86imjwjxvnqqaahdfvilmmd21-python3-3.8.12/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: b'/homeless-shelter'
```

So it looks like we need to at least set `HOME` to a tempdir before the `checkPhase`
