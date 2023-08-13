From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: fork from nixos/gitea (split)
Date: Sun, 13 Aug 2023 22:31:03 +0000
Message-ID: <248310.c1676480490@nixpkgs.nixlore.dev>
In-Reply-To: <248310@nixpkgs.nixlore.dev>
References: <248310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248310#issuecomment-1676480490
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Migrating an existing forgejo instance using nixos/gitea needs to be done manually.

Here are the steps that worked for me:

- stop service
- move state dir
- rename database user
- rename database
- switch
- chown state dir to forgejo user
- restart service

roughly (from memory; for postgres backend)

```sh
systemctl stop gitea
mv /var/lib/gitea /var/lib/forgejo
runuser -u postgres -- psql -c '
  ALTER USER gitea RENAME TO forgejo;
  ALTER DATABASE gitea RENAME TO forgejo;
'
nixos-rebuild switch
chown -R forgejo:forgejo /var/lib/forgejo
systemctl restart forgejo
```
