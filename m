From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-import-* attempts to load all keys, not just its own
Date: Sun, 27 Nov 2022 01:19:27 +0000
Message-ID: <203083.c1328146687@nixpkgs.nixlore.dev>
In-Reply-To: <203083@nixpkgs.nixlore.dev>
References: <203083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203083#issuecomment-1328146687
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think this is fundamentally the same issue as #202164. Basically, when there are multiple pools and `boot.zfs.requestEncryptionCredentials` is a list, we accidentally run `zfs list` with no dataset argument in the import service for pools that have no datasets in the list. So those services end up iterating over *all datasets on all pools* instead of none.
