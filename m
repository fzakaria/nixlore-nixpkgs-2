From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Mon, 31 Aug 2020 11:19:21 +0000
Message-ID: <93073.rc480064691@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc468475818@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc468475818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r480064691
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -992,24 +1011,18 @@ in
> [...]
> -      "tmpfiles.d/static-nodes-permissions.conf".source = "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf";
> -      "tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
> -      "tmpfiles.d/systemd-nologin.conf".source = "${systemd}/example/tmpfiles.d/systemd-nologin.conf";
> -      "tmpfiles.d/systemd-nspawn.conf".source = "${systemd}/example/tmpfiles.d/systemd-nspawn.conf";
> -      "tmpfiles.d/systemd-tmp.conf".source = "${systemd}/example/tmpfiles.d/systemd-tmp.conf";
> -      "tmpfiles.d/tmp.conf".source = "${systemd}/example/tmpfiles.d/tmp.conf";
> -      "tmpfiles.d/var.conf".source = "${systemd}/example/tmpfiles.d/var.conf";
> -      "tmpfiles.d/x11.conf".source = "${systemd}/example/tmpfiles.d/x11.conf";

I've just opened #96755 to track this.

> Also, what do you think about using buildEnv, and its priorities mechanism?

Sounds like an improvement to me as it doesn't require Nixpkgs patches anymore but it's likely still a pretty verbose solution that isn't that use friendly (though I would be ok with it and I'm not sure if we could easily do better).

I guess a pretty compact snipped to use this would look something like this:
```nix
systemd.tmpfiles.packages = [
  (lib.hiPrio (pkgs.writeTextDir "lib/tmpfiles.d/tmp.conf" ''
    # Disabled
  ''))
];
```
