From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra Maintenance: Complete. Please report issues here.
Date: Thu, 28 Jan 2021 15:25:27 +0000
Message-ID: <111017.c769161659@nixpkgs.nixlore.dev>
In-Reply-To: <111017@nixpkgs.nixlore.dev>
References: <111017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111017#issuecomment-769161659
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stopped the hydra services `systemctl stop 'hydra-*'` on Ceres, then stopped postgres on Haumea. I took a snapshot after it fully stopped:

```
[root@haumea:~]# zfs snapshot rpool/safe/postgres@pre-deploy

[root@haumea:~]# zfs list -t snapshot rpool/safe/postgres
NAME                                       USED  AVAIL     REFER  MOUNTPOINT
[...snip...]
rpool/safe/postgres@2021-01-28T15:20:00Z  37.2M      -      293G  -
rpool/safe/postgres@pre-deploy               0B      -      293G  -

```

and verified it replicated:

```
rpool/backups/nixos.org/haumea/safe/postgres@2021-01-28T15:20:00Z  43.1M      -      591G  -
rpool/backups/nixos.org/haumea/safe/postgres@pre-deploy               0B      -      591G  -
rpool/backups/nixos.org/haumea/safe/postgres@2021-01-28T15:22:55Z     0B      -      591G  -
```
