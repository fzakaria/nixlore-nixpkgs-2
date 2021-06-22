From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on sshfs file systems
Date: Tue, 22 Jun 2021 11:56:32 +0000
Message-ID: <127783.c865919738@nixpkgs.nixlore.dev>
In-Reply-To: <127783@nixpkgs.nixlore.dev>
References: <127783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127783#issuecomment-865919738
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be nice to also mention creating a restricted user for sshfs access, something like this

```nix
  users.users.sshfs = {
    isSystemUser = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFqPgvGjxjdH2qlQD2y4VDPpAlMB7sc1TphiI3jPnTNu sshfs@my-server"
    ];
  };

  services.openssh = {
    enable = true;
    allowSFTP = false;
    extraConfig = ''
      Subsystem sftp internal-sftp
      Match user sshfs
        ForceCommand internal-sftp
        ChrootDirectory /some/dir
        AllowTcpForwarding no
        X11Forwarding no
    '';
  };

```
