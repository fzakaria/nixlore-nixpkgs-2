From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/guix: init at 1.3.0
Date: Tue, 14 Dec 2021 20:27:55 +0000
Message-ID: <150130.c993954344@nixpkgs.nixlore.dev>
In-Reply-To: <150130@nixpkgs.nixlore.dev>
References: <150130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150130#issuecomment-993954344
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks things in subtle ways. Just use the official instructions https://guix.gnu.org/manual/en/guix.html#Binary-Installation for now and then
```nix
{
  users = {
    extraUsers = lib.fold (a: b: a // b) { } (builtins.map
      (i: {
        "guixbuilder${i}" = {
          group = "guixbuild";
          extraGroups = [ "guixbuild" ];
          home = "/var/empty";
          shell = pkgs.nologin;
          description = "Guix build user ${i}";
          isSystemUser = true;
        };
      }) [ "01" "02" "03" "04" "05" "06" "07" "08" "09" "10" ]);
    extraGroups.guixbuild = { name = "guixbuild"; };
  };

  # /root/.config/guix/current/lib/systemd/system/guix-daemon.service
  systemd.services.guix-daemon = {
    enable = true;
    description = "Build daemon for GNU Guix";
    serviceConfig = {
      ExecStart = "/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
      Environment = [ "GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale" "LC_ALL=en_US.utf8" ];
      RemainAfterExit = "yes";

      # See <https://lists.gnu.org/archive/html/guix-devel/2016-04/msg00608.html>.
      # Some package builds (for example, go@1.8.1) may require even more than
      # 1024 tasks.
      TasksMax = "8192";
    };
    wantedBy = [ "multi-user.target" ];
  };
}
```
and
```bash
export PATH="/var/guix/profiles/per-user/root/current-guix/bin:$PATH"
```
