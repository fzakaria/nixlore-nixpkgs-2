From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Mon, 22 Mar 2021 13:42:52 +0000
Message-ID: <117217.rc598725497@nixpkgs.nixlore.dev>
In-Reply-To: <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.patch.87f578a36fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r598725497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/common.nix b/pkgs/tools/filesystems/sshfs-fuse/common.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # The tests need fusermount:
> +    mkdir bin && cp ${fuse}/bin/fusermount3 bin/fusermount
> +    export PATH=bin:$PATH
> +    # Can't access /dev/fuse within the sandbox: "FUSE kernel module does not seem to be loaded"
> +    substituteInPlace test/util.py --replace "/dev/fuse" "/dev/null"
> +    # TODO: "fusermount executable not setuid, and we are not root"
> +    # We should probably use a VM test instead
> +    python3 -m pytest test/

```suggestion
    ${python.interpreter} -m pytest test/
```
