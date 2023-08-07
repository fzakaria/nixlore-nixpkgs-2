From: "barrowkwan" <barrowkwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner service failed to start - Runner.Listener was referenced from the wrong directory
Date: Mon, 07 Aug 2023 20:56:56 +0000
Message-ID: <247819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247819
X-GitHub-Login: barrowkwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrade NixOS to 22.05 with github-runner v 2.306.0,  github-runner service to start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade NixOS to 23.05
2. Upgrade github-runner to 2.306.0
3. restart github-runner , it failed to start

### Expected behavior
github-runner should run as expected

### Screenshots
Aug 07 13:37:39 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:37:39 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:37:39 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:37:44 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:37:44 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined
Aug 07 13:37:44 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:37:44 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:37:44 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:37:49 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:37:49 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined
Aug 07 13:37:49 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:37:49 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:37:49 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:37:54 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:37:54 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined
Aug 07 13:37:54 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:37:54 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:37:54 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:37:59 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:37:59 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined
Aug 07 13:37:59 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:37:59 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:37:59 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:38:04 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:38:04 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined
Aug 07 13:38:04 github-runner-1 runsvc.sh[2160]: Runner listener fail to start with error spawn /nix/store/56iwmxkb6nfzy7gj1k4xid6q4abg30j9-github-runner-2.306.0/lib/bin/Runner.Listener ENOENT
Aug 07 13:38:04 github-runner-1 runsvc.sh[2160]: Runner listener exited with error code -2
Aug 07 13:38:04 github-runner-1 runsvc.sh[2160]: Runner listener exit with undefined return code, re-launch runner in 5 seconds.
Aug 07 13:38:09 github-runner-1 runsvc.sh[2160]: Starting Runner listener with startup type: service
Aug 07 13:38:09 github-runner-1 runsvc.sh[2160]: Started listener process, pid: undefined

### Additional context
This seem broken since  the commit
https://github.com/NixOS/nixpkgs/commit/2f813ae18b27bd926595be2b9e9e7f7e696af193

this files ( RunnerService.js, runsvc.sh, etc.. ) have moved from $out/lib to $out/lib/github-runner,  however, in RunnerService.js,  it used relative path to reference Runner.Listener which caused it failed to find the file after this files moved.

`
var runService = function () {
  var listenerExePath = path.join(__dirname, "../bin/Runner.Listener");
  var interactive = process.argv[2] === "interactive";

  if (!stopping) {
    try {
....
`

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247819
