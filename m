From: "wueestry" <wueestry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Appimage-run: Browser redirect for login not working
Date: Sat, 23 Sep 2023 10:02:54 +0000
Message-ID: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864
X-GitHub-Login: wueestry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In order to login to nvidias' omniverse appimage, it requires a login via browser redirection. After entering your email you should be redirected to the browser to authenticate yourself. The login page is opened on `localhost:33480/` but the redirection back to the appimage does not work (after confirmation to let app access browser redirection).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `appimage-run`
2. Download [Omniverse appimage](https://www.nvidia.com/en-us/omniverse/download)
3. Run `appimage-run omniverse-launcher-linux`
4. Enter email address in login
5. Enter password in browser to complete authentication

### Expected behavior
After entering password in browser should result appimage to complete authentication and allow access to app, but app stuck in login screen

### Screenshots
```
11:36:53.859 › (node:2) UnhandledPromiseRejectionWarning: Error: ENOENT: no such file or directory, access '~/.nvidia-omniverse/config/auth.toml'
11:36:53.859 › (node:2) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 33)
```

Getting these messages when running the appimage. Not sure if they affect the result of the login process. But the message keeps spawning every 5 seconds.

### Notify maintainers
@symphorien

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.05 (Stoat), 23.05.20230823.fc94491`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256864
