From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sat, 13 Aug 2022 15:13:04 +0000
Message-ID: <186325.r1071972339@nixpkgs.nixlore.dev>
In-Reply-To: <186325@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#pullrequestreview-1071972339
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Can you explain what crashes you saw?  I tested the last pull-request on `aarch64-linux` and had no issues.  If you experienced problems I would like to know what I can test in the future to catch this :)
2. What problem are you trying to solve by setting `RUNNER_ROOT`?  I tried to find what this variable does, but the only relevant result was this nixpkgs issue: #158970

Unfortunately with this pull-request I can no longer start a runner on `aarch64-linux`.

```text
systemd[1]: Starting GitHub Actions runner...
systemd[1]: Started GitHub Actions runner.
runsvc.sh[30835]: /nix/store/97dfdd78d6rf580wj11x3knfpr1f2qpd-github-runner-2.295.0/bin/runsvc.sh: line 17: ./externals/node16/bin/node: No such file or directory
systemd[1]: github-runner.service: Main process exited, code=exited, status=127/n/a
systemd[1]: github-runner.service: Failed with result 'exit-code'.
```

With #186173 it works on `aarch64-linux`:

```text
systemd[1]: Starting GitHub Actions runner...
systemd[1]: Started GitHub Actions runner.
runsvc.sh[31296]: Starting Runner listener with startup type: service
runsvc.sh[31296]: Started listener process, pid: 31310
runsvc.sh[31296]: Started running service
runsvc.sh[31296]: √ Connected to GitHub
runsvc.sh[31296]: Current runner version: '2.295.0'
runsvc.sh[31296]: 2022-08-13 15:09:49Z: Listening for Jobs
```
