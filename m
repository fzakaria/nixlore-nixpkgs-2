From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH host key changing on every boot
Date: Mon, 10 Oct 2022 06:39:52 +0000
Message-ID: <195073.c1272845575@nixpkgs.nixlore.dev>
In-Reply-To: <195073@nixpkgs.nixlore.dev>
References: <195073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195073#issuecomment-1272845575
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have / on tmpfs you better be using some tool to diff the state before shutting down the system, otherwise you risk loosing data that hasn't been made persistent.
A simple solution is this:

```nix
{ lib, pkgs, ... }:

with lib;

let
  # Utility to save a snapshot of the root tree
  save-root = pkgs.writers.writeDashBin "save-root"
    ''
      ${pkgs.findutils}/bin/find \
        / -xdev \( -path /tmp -o -path /var/tmp -o -path /var/log/journal \) \
        -prune -false -o -print0 | sort -z | tr '\0' '\n' > "$1"
    '';

  # Utility to compare the root tree
  diff-root = pkgs.writers.writeDashBin "diff-root"
    ''
      export PATH=${with pkgs; makeBinPath [ diffutils less ]}:$PATH
      current="$(mktemp current-root.XXX --tmpdir)"
      trap 'rm "$current"' EXIT INT HUP
      ${save-root}/bin/save-root "$current"
      diff -u /run/initial-root "$current" --color=always | ''${PAGER:-less -R}
    '';

in

{
  environment.systemPackages = [ diff-root ];

  systemd.services.save-root-snapshot =
    { description = "save a snapshot of the initial root tree";
      wantedBy = [ "sysinit.target" ];
      requires = [ "-.mount" ];
      after = [ "-.mount" ];
      serviceConfig.Type = "oneshot";
      serviceConfig.RemainAfterExit = true;
      serviceConfig.ExecStart = ''${save-root}/bin/save-root /run/initial-root'';
    };

}
```

You can see a list of all files that have been created since boot with `sudo diff-root`.
