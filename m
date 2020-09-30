From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3 -m venv` creates virtualenv with read-only files that cannot be replaced
Date: Wed, 30 Sep 2020 11:01:44 +0000
Message-ID: <99156.c701319403@nixpkgs.nixlore.dev>
In-Reply-To: <99156@nixpkgs.nixlore.dev>
References: <99156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99156#issuecomment-701319403
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is totally independent of `/nix/store`. Even without `--copies` there are no symlinks (directly) into `/nix/store`:
```
$ find foo -type l | xargs ls -al
lrwxrwxrwx 1 jherland users 38 Sep 30 12:54 foo/bin/python -> /home/jherland/.nix-profile/bin/python
lrwxrwxrwx 1 jherland users  6 Sep 30 12:54 foo/bin/python3 -> python
lrwxrwxrwx 1 jherland users  3 Sep 30 12:54 foo/lib64 -> lib
```
Everything else is written/copied by the `venv` module. That said, I speculate (but haven't confirmed) that it might be copying the permission bits from some original/template file under `/nix/store`.
