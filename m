From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 28 Jan 2023 16:26:15 +0000
Message-ID: <108984.c1407432884@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1407432884
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 Thanks, I did see that comment linked from elsewhere, either in this discussion, or in a related one.

However, if I understand the comment correctly, I don't think it applies in our use case. We have several dedicated macOS remote builders (let's call them `mac1`, `mac2`, etc.), which appear in our `x86_64-linux` NixOS dedicated builder's `/etc/nix/machines` file; let's call that machine `nixos1`. `mac1` etc. are not for interactive use: they only build derivations that are delegated by `nixos1`.

`nixos1` cannot build `aarch64-linux` derivations, but virtualized `aarch64-linux` NixOS VMs running on `mac1` etc. could. So what we'd like to do is have `mac1` etc. run these `aarch64-linux` VMs (let's call them `arm1` etc.), list those VMs in `nixos1`'s `/etc/nix/machines` file, and then have `nixos1` delegate `aarch64-linux` jobs to those VMs. Therefore, unless I'm missing something, the comment does not apply in our case, because the host is not delegating any jobs to the guest, only `nixos1` is.

Perhaps it's possible that `nixos1` could ask `arm1` to build platform-independent derivation `foo` at the same time as it's asking `mac1` to build it? But even in this case, I assume that whichever remote builder wins the race will go first while the other waits for the lock, then proceeds (and presumably sees that the derivation has magically appeared in the store in the meantime). In any case, I wouldn't expect a deadlock to occur in this scenario.
