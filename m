From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: most plugins not working
Date: Thu, 16 Jun 2022 20:52:08 +0000
Message-ID: <177926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177926
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting netdata, most collector plugins fail to start. Here is a list of the failing plugins:

- `freeipmi.plugin`
- `perf.plugin`
- `charts.d.plugin`
- `python.d.plugin`
- `ioping.plugin`
- `fping.plugin`
- `node.d.plugin`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.netdata.enable = true;`
2. `journalctl -u netdata.service`

### Expected behavior
I expected the plugins to work. (duh)
I remember them working earlier, but in the git history I cannot find anything that would affect their performance, apart from maybe https://github.com/NixOS/nixpkgs/pull/72187

### Screenshots
journalctl snippet:
```log
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/nfacct.plugin' running on pid 1115976
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/node.d.plugin' running on pid 1115977
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/go.d.plugin' running on pid 1115980
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/ioping.plugin' running on pid 1115982
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/fping.plugin' running on pid 1115981
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/python.d.plugin' running on pid 1115983
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/charts.d.plugin' running on pid 1115984
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/freeipmi.plugin' running on pid 1115986
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/perf.plugin' running on pid 1115987
Jun 16 22:31:36 z800 netdata[1115906]: connected to '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/apps.plugin' running on pid 1115985
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/node.d.plugin' (pid 1115977) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115977 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/node.d.plugin' (pid 1115977) exited with error code 127 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115964 finished
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115979 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/fping.plugin' (pid 1115981) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: TC: tc-qos-helper.sh exited with code 127. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: cleaning up...
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115955 finished
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115981 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/fping.plugin' (pid 1115981) exited with error code 127 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115963 finished
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115978 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: Execution of anonymous statistics script returned 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/ioping.plugin' (pid 1115982) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115982 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: thread created with task id 1115988
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/ioping.plugin' (pid 1115982) exited with error code 127 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: set name of thread 1115988 to ANALYTICS
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115957 finished
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/python.d.plugin' (pid 1115983) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115983 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/python.d.plugin' (pid 1115983) exited with error code 127 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115959 finished
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/charts.d.plugin' (pid 1115984) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115984 exited with code 127.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/charts.d.plugin' (pid 1115984) exited with error code 127 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115961 finished
Jun 16 22:31:36 z800 netdata[1115906]: called DISABLE. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/perf.plugin' (pid 1115987) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115987 exited with code 1.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/perf.plugin' (pid 1115987) exited with error code 1 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115966 finished
Jun 16 22:31:36 z800 netdata[1115906]: read failed: end of file
Jun 16 22:31:36 z800 netdata[1115906]: PARSER ended
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/freeipmi.plugin' (pid 1115986) disconnected after 0 successful data collections (ENDs).
Jun 16 22:31:36 z800 netdata[1115906]: child pid 1115986 exited with code 1.
Jun 16 22:31:36 z800 netdata[1115906]: '/nix/store/83jwyriqvra4fpvxlc8ch3120880h1vm-wrapped-plugins/libexec/netdata/plugins.d/freeipmi.plugin' (pid 1115986) exited with error code 1 and haven't collected any data. Disabling it.
Jun 16 22:31:36 z800 netdata[1115906]: thread with task id 1115967 finished
```
### Additional context
Since there is a python plugin, I would expect `pkgs.python3` to be included in the `buildInputs`, however it doesn't seem to be. Could this be the problem, or am I missing something?

### Notify maintainers

No one is currently maintaining the netdata package.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43-hardened1, NixOS, 22.11 (Raccoon), 22.11.20220611.90cd545`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177926
