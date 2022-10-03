From: "Jonasmadsen" <Jonasmadsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unity (unity-editor and unityhub) reproducible crashing.
Date: Mon, 03 Oct 2022 00:49:39 +0000
Message-ID: <194137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194137
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unity doesn't immediately crash, but will consistently upon simple usage.

### Steps To Reproduce for unity-editor
Steps to reproduce the behavior:
1. export NIXPKGS_ALLOW_UNFREE=1
2. nix-shell -p unity3d
3. unity-editor
4. Start a new 3d project, it will complain a bit but just tryagain and continue
5. The unity editor should now be open
8.  Try to save the project: file -> save (or CTRL + S)
9. Unity will freeze for a bit then crash with error: "Trace/breakpoint trap (core dumped)"

### Steps To Reproduce for unityhub
Steps to reproduce the behavior:
1. export NIXPKGS_ALLOW_UNFREE=1
2. nix-shell -p unityhub
3. unityhub-2.3.2
4. The unity hub should open
5. Go to "installs" -> "add" -> "unity 2021.3.11f (LTS)" -> "next" -> choose whatever -> "next" -> "agree" -> "done"
6. wait for install
7. go to "project"
8. "new" -> "create"
9. open the project.
10. The editor should be open now (but a different version than above)
11. Try to save the project: file -> save (CTRL + S) (Actually sometimes works, but sometimes crahses)
12. Right click in "Assets" pane in the bottom -> Create -> Material
13. In the inspector to the right click on color to change color of material (is probably white by defualt)
14. Observe crash after couple seconds.

### Expected behavior
Unity to not crash using basic functionality

### Additional context
My system specs:
Ryzen 5700G
64 GB 4000 RAM
Might be relevant that im using a recent apu with fast memory (instead of usual dedicated gpu)

Very interesting that:
One unity cannot save while the other can.
One unity cannot open material color box while the other can.

Either way both unity versions are broken since this basic functionality is needed in any case.
I have not tried other unity versions, there are many. If you find one that works I will be happy to use it.

### Notify maintainers
@tesq0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.19.11, NixOS, 22.05 (Quokka), 22.05.3389.9cac4585028`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194137
