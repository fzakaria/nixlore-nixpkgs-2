From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backintime errors out on launch (Module 'packaging' not found)
Date: Sat, 29 Jul 2023 18:33:13 +0000
Message-ID: <241966.c1656820231@nixpkgs.nixlore.dev>
In-Reply-To: <241966@nixpkgs.nixlore.dev>
References: <241966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241966#issuecomment-1656820231
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Update on this - it seems `backintime-common` has the same issue.
```
backintime                                                    
Traceback (most recent call last):
  File "/nix/store/0vph10hp0j136rlx8khd7rz11m3gkpsy-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/backintime.py", line 28, in <module>
    import config
  File "/nix/store/0vph10hp0j136rlx8khd7rz11m3gkpsy-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/config.py", line 45, in <module>
    import tools
  File "/nix/store/0vph10hp0j136rlx8khd7rz11m3gkpsy-backintime-common-1.3.3/lib/python3.10/site-packages/backintime/common/tools.py", line 37, in <module>
    from packaging.version import Version
ModuleNotFoundError: No module named 'packaging'
```
same steps to reproduce, just replacing `nix shell nixpkgs#backintime` with `nix shell nixpkgs#backintime-common` and executing`backintime` instead of `backintime-qt`
