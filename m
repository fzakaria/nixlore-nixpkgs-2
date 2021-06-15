From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/home-assistant: NixOS is an unsupported installation method
Date: Tue, 15 Jun 2021 16:27:38 +0000
Message-ID: <126895.c861647196@nixpkgs.nixlore.dev>
In-Reply-To: <126895@nixpkgs.nixlore.dev>
References: <126895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126895#issuecomment-861647196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the commit message needs to be corrected though.

Updated, thanks.

Before:
```
❯ ./parse-requirements.py
$ mypy --ignore-missing-imports ./parse-requirements.py
Success: no issues found in 1 source file
Generating component-packages.nix for version 2021.6.4
651 / 994 components supported, i.e. 65.49%
         Outdated dependencies         
┏━━━━━━━━━━━━━━━┳━━━━━━━━━━━━┳━━━━━━━━┓
┃ Package       ┃ Current    ┃ Wanted ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━━━━╇━━━━━━━━┩
│ numpy         │ 1.20.2     │ 1.20.3 │
│ pydroid-ipcam │ 2021-06-01 │ 0.8    │
│ pyotgw        │ 2021-03-25 │ 1.1b1  │
│ sqlalchemy    │ 1.3.23     │ 1.4.13 │
└───────────────┴────────────┴────────┘
```

After:
```
❯ ./parse-requirements.py
$ mypy --ignore-missing-imports ./parse-requirements.py
Success: no issues found in 1 source file
Generating component-packages.nix for version 2021.6.4
647 / 994 components supported, i.e. 65.09%
         Outdated dependencies         
┏━━━━━━━━━━━━━━━┳━━━━━━━━━━━━┳━━━━━━━━┓
┃ Package       ┃ Current    ┃ Wanted ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━━━━╇━━━━━━━━┩
│ iaqualink     │ 0.3.4      │ 0.3.90 │
│ numpy         │ 1.20.2     │ 1.20.3 │
│ pydroid-ipcam │ 2021-06-01 │ 0.8    │
│ pyotgw        │ 2021-03-25 │ 1.1b1  │
└───────────────┴────────────┴────────┘
```
