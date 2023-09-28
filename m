From: "jeffdik" <jeffdik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: 8.10.9 -> 8.10.16
Date: Thu, 28 Sep 2023 22:51:11 +0000
Message-ID: <256365.c1740097745@nixpkgs.nixlore.dev>
In-Reply-To: <256365@nixpkgs.nixlore.dev>
References: <256365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256365#issuecomment-1740097745
X-GitHub-Login: jeffdik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your work on this!

I think this fixes CVE-2023-4863 for 1password[1] and maybe should be listed on [CVE-2023-4863 (libwebp heap buffer overflow) tracking · Issue #254798 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/254798).

[Security advisory for 1Password 8 for Mac, Windows and Linux](https://support.1password.com/kb/202309/) mentions that 1password 8.10.15 contains the fix for CVE-2023-4863.

If you use [`strings` and `grep`](https://stackoverflow.com/questions/50345957/how-to-display-version-of-electron-environment-in-an-electron-app/75089818#75089818), it looks like 1password 8.10.9 uses Electron 25.0.1:
```
> strings /nix/store/xfwqr8vykb3gixqqflq6x07kd3afbnll-1password-8.10.9/share/1password/1password | grep '^Chrome/[0-9.]* Electron/[0-9]'
Chrome/114.0.5735.45 Electron/25.0.1
```

1password 8.10.16 uses Electron 25.8.1:
```
> strings /nix/store/ifxm9pagcf70dk01zf6yzbb0jzfrffb5-1password-8.10.16/share/1password/1password | grep '^Chrome/[0-9.]* Electron/[0-9]'
Chrome/114.0.5735.289 Electron/25.8.1
```

Based on the above, I think 1password doesn't use the system `libwebp` and has a bundled version of Electron.

[Release electron v25.8.1 · electron/electron](https://github.com/electron/electron/releases/tag/v25.8.1) says Electron 25.8.1 has the fix for CVE-2023-4863.

Does this look right to you, and should this release be listed on [CVE-2023-4863 (libwebp heap buffer overflow) tracking · Issue #254798 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/254798) and backported to NixOS 23.05?

[1]: [Security advisory for 1Password 8 for Mac, Windows and Linux](https://support.1password.com/kb/202309/)
