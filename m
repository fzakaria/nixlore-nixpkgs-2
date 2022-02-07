From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 16:57:16 +0000
Message-ID: <157329.rc800862770@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800862770
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +- `etc` sets up the contents of `/etc`, this includes systemd units and
> +  excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` (which are managed by
> +  the `users` snippet)
> +- `hostname` sets the system's hostname
> +- `modprobe` sets the path to the `modprobe` binary for module auto-loading
> +- `nix` prepares the nix store and adds a default initial channel
> +- `specialfs` is responsible for mounting filesystems like `/proc` and `sys`
> +- `users` creates and removes users and groups

```suggestion
- `etc` sets up the contents of `/etc` including systemd units
- `hostname` sets the system's hostname (`/etc/hostname`)
- `modprobe` sets the path to the `modprobe` binary for module auto-loading
- `nix` prepares the nix store and adds a default initial channel
- `specialfs` is responsible for mounting filesystems like `/proc` and `/sys`
- `users` creates and removes users and groups by rewriting `/etc/passwd`,
  `/etc/group`, and `/etc/shadow`
```
