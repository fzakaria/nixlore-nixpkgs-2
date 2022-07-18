From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VScode-fhs alters Terminal such that julia-bin segfaults
Date: Mon, 18 Jul 2022 13:03:41 +0000
Message-ID: <181950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181950
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgradeing to channel 22.05 I no longer can use julia (from `julia-bin`) within vscode (from `vscode-fhs`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `julia-bin` and `vscode-fhs`
2. open vscode and the terminal within it
3. try to execute `julia` on the terminal
4. within julia run `import Pkg; Pkg.status()`
5. This is will throw a `[1]    2539 segmentation fault (core dumped)  julia`

Executing the same steps in a normal terminal (not within vscode-fhs) will run correctly.
And also before the upgrade to channel 22.05 it worked all correct.

### Expected behavior
VSCode is a tool for programming, hence its integrated terminal should work with normal programming languages executables like julia.

### Screenshots
in vscode
![image](https://user-images.githubusercontent.com/4255480/179516335-76cb63cd-2f9f-4f5e-b495-2d0e872520b6.png)

in konsole
![image](https://user-images.githubusercontent.com/4255480/179516485-052f338c-ae32-4dbe-be43-0981bb601874.png)

### Additional context
This renders vscode-fhs pretty unusable, as also the Julia extension does not work correctly

### Notify maintainers
@eadwu @synthetica @maxeaubrey @bobby285271 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.18.10, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05, nixos-unstable"`
- channels(MYUSERNAME): `"nixos-21.05.1226.f77036342e2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181950
