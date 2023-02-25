From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 09:43:08 +0000
Message-ID: <218182.c1445042403@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445042403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gives this error when run.
```
Traceback (most recent call last):
  File "/nix/store/hgfywbjdmq8g1v41irz0c9dpr7z94drx-python3.10-click-22-02-2023/bin/..click-wrapped-wrapped", line 33, in <module>
    gi.require_version('Click', '0.4')
  File "/nix/store/wzlmy72fpjz7jkbaqiswpcqjfq3ifvcx-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Click not available
```
---

Here's my shot at packaging this: [OPNA2608/nixpkgs@init/lomiri-junk:pkgs/tools/package-management/ubtouch-click](https://github.com/OPNA2608/nixpkgs/blob/init/lomiri-junk/pkgs/tools/package-management/ubtouch-click/default.nix)

Produces a binary that at least displays the help message, dunno how functional it is so feel free to test it if you know how. Haven't gotten back to making the tests work, busy with other Lomiri stuff rn.
Feel free to cherry-pick, bump & add yourself as maintainer if you'd like. You'll have to inherit your `dbus-test-runner` patch or also init that package for that: [OPNA2608/nixpkgs@init/lomiri-junk:pkgs/development/libraries/dbus-test-runner](https://github.com/OPNA2608/nixpkgs/blob/init/lomiri-junk/pkgs/development/libraries/dbus-test-runner/default.nix)
