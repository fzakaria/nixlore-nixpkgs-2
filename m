From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] systemd config check
Date: Thu, 23 Oct 2025 07:11:41 +0000
Message-ID: <211048.c3435474844@nixpkgs.nixlore.dev>
In-Reply-To: <211048@nixpkgs.nixlore.dev>
References: <211048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211048#issuecomment-3435474844
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `systemd-analyze verify` has caveats which are extensively discussed in #360426, including [a potential patch to nixpkgs](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/nixos-systemd-0001-optional-build-time-systemd-verify.patch?h=331dc43d1410f4de782d40374ea7d1e715ced004) which I've been carrying in my infrastructure ever since.

The patch would've also caught the issue of a mismatched key mentioned in the OP:

```text
system-units> building '/nix/store/7lsyhpphvryyy3255w7r7a4i807ndxm3-system-units.drv'
system-units> /nix/store/7ydnj46izkbwz1k6mwppx7dfv8yk9yg5-system-units/a.service:14: Unknown key 'foo' in section [Service], ignoring.
system-units>
system-units> Failed to verify systemd configuration.
system-units> You can disable this check using `systemd.verifyDefaultTarget`.
error: builder for '/nix/store/7lsyhpphvryyy3255w7r7a4i807ndxm3-system-units.drv' failed with exit code 1;
```

(sorry for the necro, just stumbled over this on my search because apparently that patch doesn't apply cleanly anymore)
