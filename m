From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser crashes on unstable
Date: Thu, 08 Apr 2021 07:42:31 +0000
Message-ID: <118784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118784
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated nixpkgs to a recent nixos-unstable (`3d1a7716d7f1fccbd7d30ab3b2ed3db831f43bde`) which contains #116724, #118084, #118263.

After the update, as soon as I invoke `:version` command in qutebrowser or try to open a downloaded file from qutebrowser or just start it as `qutebrowser -V`, it crashes with an error (`QVersionNumber` part is always the same):
```
Traceback (most recent call last):
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/bin/.qutebrowser-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/qutebrowser.py", line 218, in main
    return app.run(args)
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/app.py", line 105, in run
    print(version.version_info())
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/utils/version.py", line 850, in version_info
    dist = distribution()
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/utils/version.py", line 165, in distribution
    dist_version = utils.VersionNumber.parse(info[version_key])
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/utils/utils.py", line 129, in parse
    return cls(*ver.normalized().segments())
  File "/nix/store/h08av6vp71nqx8855p9ih9h8dfk6g65r-qutebrowser-2.1.1/lib/python3.8/site-packages/qutebrowser/utils/utils.py", line 92, in __init__
    self._ver = QVersionNumber(*args)
TypeError: arguments did not match any overloaded call:
  QVersionNumber(): too many arguments
  QVersionNumber(Iterable[int]): argument 1 has unexpected type 'int'
  QVersionNumber(int): too many arguments
  QVersionNumber(int, int): too many arguments
  QVersionNumber(int, int, int): too many arguments
  QVersionNumber(QVersionNumber): argument 1 has unexpected type 'int'

```
/cc @dotlambda  @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118784
