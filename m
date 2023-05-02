From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gdk-ERROR when starting bottles
Date: Tue, 02 May 2023 19:49:13 +0000
Message-ID: <229535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229535
X-GitHub-Login: Wraul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I wanted to experiment a bit with the bottles application, but I'm getting an error message when I try to start it.
I'm not sure if this is an issue with the bottles derivation or if it is something that I'm doing wrong.

### Steps To Reproduce
1. install the bottles package either by adding it to `environment.systemPackages` or by a temporary shell using `nix-shell -p bottles`.
2. Try to start the application from the terminal by running `bottles`.
3. An error message is shown and the application doesn't start.

### Expected behavior
That the application starts and the graphical UI is shown.

### Screenshots
The error message
```
20:58:40 (INFO) Bottles Started!

(bottles:2): Gdk-ERROR **: 20:58:40.270: The program 'bottles' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadAccess (attempt to access private resource denied)'.
  (Details: serial 370 error_code 10 request_code 130 (MIT-SHM) minor_code 1)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

### Additional context
I'm using Wezterm and Xmonad,

### Notify maintainers

@psydvl
@SCOTT-HAMILTON 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab"`
 - nixpkgs: `/nix/store/wp85jingfav8k5vr5dgqnzgmyp5zc723-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229535
