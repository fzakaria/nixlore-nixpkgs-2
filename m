From: "camperboy1000" <camperboy1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Thu, 30 May 2024 16:12:52 +0000
Message-ID: <121694.c2140111136@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2140111136
X-GitHub-Login: camperboy1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another standalone home-manager user here. I just updated my Ubuntu box  from 23.10 -> 24.04 and am now running into this issue for Chromium and Slack (probably anything chromium or electron based). `kernel.unprivileged_userns_clone` is also already set to `1`. Setting the permission of the SUID sandbox binary to `4555` does workaround this for now.

I didn't have any issues when on Ubuntu 23.10, this only started happening after the upgrade to 24.04.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-31-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/7sn1rdxkdszc3mmqk61fhf3vmvakqnhb-source`
```
