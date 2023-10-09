From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecryptfs
Date: Mon, 09 Oct 2023 19:29:53 +0000
Message-ID: <231554.c1753583107@nixpkgs.nixlore.dev>
In-Reply-To: <231554@nixpkgs.nixlore.dev>
References: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554#issuecomment-1753583107
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There were also other problems with `ecryptfs` like `ecryptfs-mount-private` not working because it cannot find a security wrapper file (which was not created; how should it have been created).

I assume you're seeing the following error when running `ecryptfs-mount-private`:

```
/nix/store/d8f1k74all48dc5qsdb8wm9da1z7r06c-ecryptfs-111/bin/.ecryptfs-mount-private-wrapped: line 69: /run/wrappers/bin/mount.ecryptfs_private: No such file or directory
```

where the path to `mount.ecryptfs_private` is actually:

```
/run/current-system/sw/bin/mount.ecryptfs_private
```
