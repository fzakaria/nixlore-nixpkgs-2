From: "shnela" <shnela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use slack on Ubuntu
Date: Thu, 09 Feb 2023 09:16:33 +0000
Message-ID: <215472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215472
X-GitHub-Login: shnela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed slack on my Ubuntu 22.04 using:
```
nix-env -iA nixpkgs.slack
```
Before I've enabled `allowUnfree` configuration.

Slack was successfully installed and opens.
Application is visible because of `PATH` configuration and I can run it from the terminal.
But when I try to find the application through UI (pressing Windows key and searching app), it's invisible (screen).

When I try to log in, I'm redirected to my web browser, but then Slack application is not recognized and I'm not redirected back to slack app (second screen).

### Steps to reproduce the behavior:
1. On Ubuntu 22.04
2. Installed slack with `nix-env -iA nixpkgs.slack`
3. Open app in terminal by typing `slack`.
4. Click `Sign in`
5. Being redirected to web browser, where I can log in.
6. Web browser is unable to redirect me back.

### Expected behaviour
I expect to be able to log in.
It also would be nice if application would be visible from te system UI:
* I can't search for the app
* The icon of app is some default gear (screen)

### Maintainers: @mmahut @maxeaubrey

### `nix-shell -p nix-info --run "nix-info -m"` results.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-28-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
![gear](https://user-images.githubusercontent.com/3773836/217768715-99a8a00c-8f97-4503-9897-559432342963.png)
![unable to log in](https://user-images.githubusercontent.com/3773836/217768719-f6e4136d-66ee-41da-9411-a70753af31ea.png)
![unable to find](https://user-images.githubusercontent.com/3773836/217768721-1c8cf778-0e9a-4cb7-b919-ea95291ecbb5.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215472
