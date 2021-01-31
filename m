From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hddtemp: add support for HDD/SSD temperature montoring
Date: Sun, 31 Jan 2021 11:32:08 +0000
Message-ID: <111383.rc567411886@nixpkgs.nixlore.dev>
In-Reply-To: <111383.patch.0630cc02cda1@nixpkgs.nixlore.dev>
References: <111383@nixpkgs.nixlore.dev> <111383.patch.0630cc02cda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111383#discussion_r567411886
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
> @@ -0,0 +1,81 @@
> [...]
> +    file=/var/lib/hddtemp/hddtemp.db
> +
> +    drives=(${toString (map (e: ''$(realpath "${e}") '') cfg.drives)})
> +
> +    cp ${pkgs.hddtemp}/share/hddtemp/hddtemp.db $file
> +    ${lib.concatMapStringsSep "\n" (e: "echo '${e}' >> $file") cfg.dbEntries}
> +
> +    exec ${pkgs.hddtemp}/bin/hddtemp ${lib.concatStringsSep " " cfg.extraArgs} \

Consider using `lib.escapeShellArgs` which would prevent users from accidentally messing up the command line. Idk if there may be a genuine use for variables or something here though.

```suggestion
    exec ${pkgs.hddtemp}/bin/hddtemp ${lib.escapeShellArgs cfg.extraArgs} \
```
