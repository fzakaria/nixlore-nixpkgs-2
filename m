From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Wed, 11 Nov 2020 17:01:45 +0000
Message-ID: <103446.c725540631@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-725540631
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion, I should have made this clearer in my earlier posts.  The problem is not `PrivateDevices` but `NoNewPrivileges`.  However, the latter is implied by a whole host of other sandboxing settings, e.g. `PrivateDevices`: https://www.freedesktop.org/software/systemd/man/systemd.exec.html#NoNewPrivileges=

The minimum set of sandboxing options which permits usage of sendmail that I was able to quickly narrow down is this:
```nix
{
  # Can remain enabled
  systemd.services.gitea.serviceConfig.PrivateMounts = lib.mkForce true;
  systemd.services.gitea.serviceConfig.PrivateTmp = lib.mkForce true;
  systemd.services.gitea.serviceConfig.ProtectControlGroups = lib.mkForce true;
  systemd.services.gitea.serviceConfig.ProtectHome = lib.mkForce true;
  systemd.services.gitea.serviceConfig.ProtectSystem = lib.mkForce "full"; # downgraded from "strict"

  # Have to be disabled
  systemd.services.gitea.serviceConfig.LockPersonality = lib.mkForce false;
  systemd.services.gitea.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;
  systemd.services.gitea.serviceConfig.NoNewPrivileges = lib.mkForce false;
  systemd.services.gitea.serviceConfig.PrivateDevices = lib.mkForce false;
  systemd.services.gitea.serviceConfig.PrivateUsers = lib.mkForce false;
  systemd.services.gitea.serviceConfig.ProtectClock = lib.mkForce false;
  systemd.services.gitea.serviceConfig.ProtectHostname = lib.mkForce false;
  systemd.services.gitea.serviceConfig.ProtectKernelLogs = lib.mkForce false;
  systemd.services.gitea.serviceConfig.ProtectKernelModules = lib.mkForce false;
  systemd.services.gitea.serviceConfig.ProtectKernelTunables = lib.mkForce false;
  systemd.services.gitea.serviceConfig.RestrictAddressFamilies = lib.mkForce [];
  systemd.services.gitea.serviceConfig.RestrictRealtime = lib.mkForce false;
  systemd.services.gitea.serviceConfig.RestrictSUIDSGID = lib.mkForce false;
  systemd.services.gitea.serviceConfig.SystemCallArchitectures = lib.mkForce "";
  systemd.services.gitea.serviceConfig.SystemCallFilter = lib.mkForce [];
}
```
However, I don't think that is a viable approach to just disable the entire sandbox only to be able to run sendmail.  I wonder whether there is a possibility to specify exceptions to the seccomp filter.
