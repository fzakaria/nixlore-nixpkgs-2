From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Thu, 14 Oct 2021 23:54:11 +0000
Message-ID: <141654.c943846784@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-943846784
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry point was deprecated a while back and I assumed it was safe to remove:

```
print(
    '------------------------------------------------------------------------------------------------------------------'
)
print(
    '2019 Jan: You can now run sickgear.py directly'
    ' (SickBeard.py now serves as a legacy convenience which prints this message on every startup)'
)
print(
    '------------------------------------------------------------------------------------------------------------------'
)
```

From looking at the service these are the options that occur to me:

1) Revert the removal of this entry point
2) Add an entrypoint config option to the nixos service/module
3) Add an entrypoint script for the nixos service/module that detects the presence of sickgear and calls it directly.

Since I broke it, I am willing to work on any of those to amend the breakage.
