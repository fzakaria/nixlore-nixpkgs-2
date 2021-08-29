From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Sun, 29 Aug 2021 13:22:27 +0000
Message-ID: <131118.c907790819@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-907790819
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu, there is a regression due to delegating the permissions only to the datasets used.
When the receiving dataset does not exist yet, setting the permission fails, and then `syncoid` cannot create the dataset.

One is not supposed to create the dataset manually, that would fail with:
```
Started Syncoid ZFS synchronization from backup@mermet.sourcephile.fr:rpool/var/postgresql to losurdo/backup/mermet/var/postgresql.
NEWEST SNAPSHOT: autosnap_2021-08-29_13:00:12_hourly                                
CRITICAL ERROR: Target losurdo/backup/mermet/var/postgresql exists but has no snapshots matching with rpool/var/postgresql!
Replication to target would require destroying existing             
target. Cowardly refusing to destroy your existing target.          
NOTE: Target losurdo/backup/mermet/var/postgresql dataset is < 64MB used - did you mistakenly run
`zfs create losurdo/backup/mermet/var/postgresql` on the target? ZFS initial
replication must be to a NON EXISTENT DATASET, which will           
then be CREATED BY the initial replication process.
```
A workaround is to manually apply permissions: `zfs allow syncoid create,mount,receive` to the parent dataset.
So I guess the `ExecStartPre=` should try to set `create,mount,receive,rollback` on the receiving dataset if it exists (`create` would be for sub-datasets), or try to set `create,mount,receive,rollback` on the parent dataset.
