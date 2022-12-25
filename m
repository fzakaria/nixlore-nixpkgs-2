From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 20:08:21 +0000
Message-ID: <161815.c1364732668@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#issuecomment-1364732668
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @posch Are you using `slurm` on NixOS via the module?

No, I'm not. I'm using a stand-alone slurm.conf. My Nixos config basically contains only the systemd services:

```
let
        mungeKeyFile = "/...";    
        slurmConfigFile = "/.../slurm.conf";
        slurmStateSaveLocation = "/var/spool/slurm/ctld";
in
{
        users.groups.munge = {};
        users.users.munge = {
                isSystemUser = true;
                group = "munge";
        };

        systemd.services.munge = {
                wantedBy = ["multi-user.target"];
                after = ["network.target" "time-sync.target"];
                serviceConfig = {
                        Type = "simple";
                        ExecStart = "${pkgs.munge}/bin/munged -F --key-file ${mungeKeyFile}";
                        ExecStartPre = [
                                "+${pkgs.coreutils}/bin/chown munge:munge ${mungeKeyFile}"
                        ];
                        PIDFile = "/run/munged.pid";
                        User = "munge";
                        Group = "munge";
                        Restart = "on-abort";
                        StateDirectory = "munge";
                        StateDirectoryMode = "0711";
                        RuntimeDirectory = "munge";
                };
        };      

        systemd.services.slurmctld = {
                wantedBy = [ "multi-user.target" ];
                after = [ "network.target" "munge.service" "nslcd.service" ];
                requires = [ "munge.service" ];
                serviceConfig = {
                        Type = "simple";
                        ExecStart = "/ngt/slurm/bin/slurmctld -D -f ${slurmConfigFile}";
                        PIDFile = "/run/slurmctld.pid";
                        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
                        LimitNOFILE = 65536;
                };
                preStart = ''
                        mkdir -p ${slurmStateSaveLocation}
                '';

        };

        systemd.services.nslcd.after = [ "network.target" ];
```
