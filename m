From: "joshniemela" <joshniemela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLMakie.jl and GLFW.jl fails to run due to missing libs (Julia)
Date: Sat, 23 Jul 2022 13:54:48 +0000
Message-ID: <182583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182583
X-GitHub-Login: joshniemela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Both `GLMakie.jl` and `GLFW.jl` return `ERROR: GLFWError (API_UNAVAILABLE): GLX: No GLXFBConfigs returned`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install julia-bin
2. Enter Julia REPL
3. `import Pkg; Pkg.add("GLFW"); using GLFW; GLFW.Window()`

### Expected behavior
Julia should open an empty window.


### Screenshots
Result:
![image](https://user-images.githubusercontent.com/88747315/180607651-146116d5-1c5d-460a-b357-593c3e76301c.png)
Expected result:
![image](https://user-images.githubusercontent.com/88747315/180608081-310c848a-853d-4ef6-b06c-6be790152b1c.png)

### Additional context
`steam-run julia` fixes the problem.

### Notify maintainers
@rob @garrison @raskin

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20220720.614a842`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
### Stack trace:
[strace.log](https://github.com/NixOS/nixpkgs/files/9173901/strace.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182583
