From: "mcpeanutbutter" <mcpeanutbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Tue, 04 Jun 2024 20:05:28 +0000
Message-ID: <121694.c2148328350@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2148328350
X-GitHub-Login: mcpeanutbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting the same error. See #308128. It also affects `youtube-music`. Also, it seems related, `ping`, which fails with `ping: Lacking privilege for icmp socket`, unless I change its permission bits.
>
> My `kernel.unprivileged_userns_clone` flag is already set to `1`.
>
> I'm running Ubuntu with home-manager.
>
> In all these cases, if I set the permission bits to 4555 (with `chmod 4555 <file>`) they all work. They are initially set to `0555`.
>
> Any suggestions on how I could work around these problems?

I'm experiencing the same issues. Affected programs are the Brave browser and Obsidian. I'm running a fresh system with Kubuntu 24.04 (haven't tried 23.10). `kernel.unprivileged_userns_clone` is `1`, which was the default value.
```shell
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-31-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/fjs1x9gz2n1dvjqcyyl6qsw110qxc2zn-source`
```
