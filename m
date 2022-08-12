From: "cofob" <cofob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxmox-backup-client packaging request
Date: Fri, 12 Aug 2022 12:54:27 +0000
Message-ID: <186282.c1213080953@nixpkgs.nixlore.dev>
In-Reply-To: <186282@nixpkgs.nixlore.dev>
References: <186282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186282#issuecomment-1213080953
X-GitHub-Login: cofob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be nice if added some sort of service that backups certain folders on a CRON timer to the server.

Like:
```nix
services.proxmox-backup.client = {
  enable = true;
  enableAutoBackup = true;
  dates = "4:45";
  data = [
    {"path" = "/some/data"; "type" = "pxar"; "name" = "filename";}
  ];
};
```
