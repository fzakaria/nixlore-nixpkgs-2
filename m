From: "sicet7" <sicet7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC
Date: Sat, 29 Mar 2025 21:41:39 +0000
Message-ID: <157918.c2764253126@nixpkgs.nixlore.dev>
In-Reply-To: <157918@nixpkgs.nixlore.dev>
References: <157918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157918#issuecomment-2764253126
X-GitHub-Login: sicet7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this same issue, 
but only if i have `proxmoxLXC.privileged = true;` in my nixos configuration on a LXC which had `--unprivileged=1` set when it was created.

`proxmoxLXC.privileged = true;` on a LXC created with `--unprivileged=0` works for me and
`proxmoxLXC.privileged = false;` on a LXC created with `--unprivileged=1` works for me.
