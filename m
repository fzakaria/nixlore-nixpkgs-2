From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Tue, 16 Feb 2021 10:12:13 +0000
Message-ID: <112891.c779732103@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-779732103
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WRT.

> However, I also tend to sometimes use a mutable systemd folder for development projects. For example, in a project that ships with a systemd unit file, it is convenient to test it locally by putting it in that folder. (I typically want to use a systemd file directly, not deploy it from a Nix expression)
>
> With the removal of that folder, managing persistent systemd units is something you can only do by deploying Nix packages (either as part of a the global Nix profile or in a configuration.nix).

A systemd user service might be appropriate for that use case.

As long as home-manager do not get merged to NixOS, you pretty much have a strong guarantee `~/.config/systemd/user/` won't be managed by Nix.

[Edit] actually, even if home-manager gets merged, it is currently generating links to the store on a service basis, leaving `~/.config/systemd/user` mutable.
