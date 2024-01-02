From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Tue, 02 Jan 2024 22:25:54 +0000
Message-ID: <259849.c1874638770@nixpkgs.nixlore.dev>
In-Reply-To: <259849@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#issuecomment-1874638770
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `backupDir` is already being created by https://github.com/NixOS/nixpkgs/blob/231237cf00b7a82500ba76aa5cfff7b2b1ef8fd7/nixos/modules/services/security/vaultwarden/backup.sh#L4, Shall we drop these lines? I see that a benefit of the new approach is now we can write to folders where we used to have no permissions to. Don't worry about the ownership:
```
       d
           Create a directory. The mode and ownership will be adjusted if specified
```
Also please use the new structured tmpfiles.d options under `systemd.tmpfiles.settings`.
