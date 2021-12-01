From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression on google-compute-engine 20190124 => 20200113.0: all binaries are lost
Date: Wed, 01 Dec 2021 11:33:12 +0000
Message-ID: <148127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148127
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google-compute-engine-20190124 provided binaries:
```shell
$ ls /nix/store/6g2pd9ip0c1vczva134xqa5axc2kqlv7-python3.8-google-compute-engine-20190124/bin
google_accounts_daemon  google_clock_skew_daemon  google_instance_setup  google_metadata_script_runner  google_network_daemon  google_optimize_local_ssd  google_set_multiqueue
```

google-compute-engine-20200113.0 doesn't:
```sh

$ ls /nix/store/n1a9avrpyi0szq991aw4jfxrpjllnyzp-python3.8-google-compute-engine-20200113.0/bin
ls: cannot access '/nix/store/n1a9avrpyi0szq991aw4jfxrpjllnyzp-python3.8-google-compute-engine-20200113.0/bin': No such file or directory
```

FYI, it also breaks https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/google-compute-config.nix which assumes these binaries to be present.

@cpcloud @zimbatm @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148127
