From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 08 Oct 2022 12:22:56 +0000
Message-ID: <147599.c1272306803@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-1272306803
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd[60366]: Failed to create directory at /var/empty/usr: Operation not permitted

That error is due to `systemd`'s `setup_namespace()`
[which calls base_filesystem_create()](https://github.com/systemd/systemd/blob/bd1f75d5fb929bd15f25d4834d8d325db25ad0fc/src/core/namespace.c#L2452-L2454) which creates [usual top level directories](https://github.com/systemd/systemd/blob/017228934833d8618774353dcccbc5ec9f78ce98/src/shared/base-filesystem.c#L31-L41).

As [proposed elsewhere](https://discourse.nixos.org/t/hardening-systemd-services/17147/18?u=julm), I think we should drop `TemporaryFileSystem=/` in favor of a `RootDirectory=` inside a `RuntimeDirectory=`, which would also make `systemd-confinement.nix` compatible with `DynamicUser=`.
