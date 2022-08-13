From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sat, 13 Aug 2022 15:27:44 +0000
Message-ID: <186325.c1214176862@nixpkgs.nixlore.dev>
In-Reply-To: <186325@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#issuecomment-1214176862
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Can you explain what crashes you saw? I tested the last pull-request on aarch64-linux and had no issues. If you experienced problems I would like to know what I can test in the future to catch this :)
> 2. What problem are you trying to solve by setting RUNNER_ROOT? I tried to find what this variable does, but the only relevant result was this nixpkgs issue: https://github.com/NixOS/nixpkgs/issues/158970 cc @newAM

1. Here is what happens on `master` on `x86_64-linux`. I haven't looked too closely at the NixOS module wrapper, but it looks like some of that logic may be causing different behavior for your test workflow.

```
$ nix-build -A github-runner
this path will be fetched (22.55 MiB download, 73.57 MiB unpacked):
  /nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0
copying path '/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0' from 'https://cache.nixos.org'...
/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0
$ ./result/bin/config.sh
touch: cannot touch '.env': Permission denied
./env.sh: line 37: .path: Permission denied
./env.sh: line 32: .env: Permission denied
./env.sh: line 32: .env: Permission denied
Unhandled exception. System.UnauthorizedAccessException: Access to the path '/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/_diag' is denied.
 ---> System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at System.IO.FileSystem.CreateDirectory(String fullPath)
   at System.IO.Directory.CreateDirectory(String path)
   at GitHub.Runner.Common.HostTraceListener..ctor(String logFileDirectory, String logFilePrefix, Int32 pageSizeLimit, Int32 retentionDays)
   at GitHub.Runner.Common.HostContext..ctor(String hostType, String logFile)
   at GitHub.Runner.Listener.Program.Main(String[] args)
/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/config.sh: line 81: 3054140 Aborted                 (core dumped) /nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/Runner.Listener configure "$@"
$ ./result/bin/run.sh
cp: cannot stat '/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run-helper.sh.template': No such file or directory
/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run.sh: line 16: /nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run-helper.sh: No such file or directory
Exiting runner...

$ RUNNER_ROOT=$(pwd) ./result/bin/run.sh
cp: cannot stat '/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run-helper.sh.template': No such file or directory
/nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run.sh: line 16: /nix/store/5ksdp3f5pkdgn3pq83s8k6361yiwy3j9-github-runner-2.295.0/lib/run-helper.sh: No such file or directory
Exiting runner...
```

2. `RUNNER_ROOT` is an environment variable added _only in the nix_ build of github-runner, relevant patch code [here](https://github.com/NixOS/nixpkgs/blob/8dc1059afe8ec6040f7cabe1a6e0c1c952dacb93/pkgs/development/tools/continuous-integration/github-runner/patches/host-context-dirs.patch#L16). In the regular runner distribution, it writes runtime configuration state to a child directory of the source code. Given that `/nix/store` is readonly at runtime, we need to specify an alternative directory for local state. At present, `RUNNER_ROOT` is [only set in the NixOS module](https://github.com/NixOS/nixpkgs/blob/8dc1059afe8ec6040f7cabe1a6e0c1c952dacb93/nixos/modules/services/continuous-integration/github-runner.nix#L139) for github-runner and isn't really documented anywhere else. For users trying to use the `github-runner` pkg derivation directly, this causes a broken-by-default experience. (When `RUNNER_ROOT` is unset the config script crashes immediately when it tries to write to the store). In addition to the default value provided in this PR, we should also probably document its behavior in the `longDescription`.
