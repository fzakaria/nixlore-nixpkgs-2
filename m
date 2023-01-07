From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Sat, 07 Jan 2023 15:51:22 +0000
Message-ID: <207631.rc1064018326@nixpkgs.nixlore.dev>
In-Reply-To: <207631.rc1063084143@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.rc1063084143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1064018326
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -7,21 +7,37 @@
> [...]
> +      hash = "sha256-NORv1XAmM39hXOz4AxbByzydZ5Zn3NbiWJeZHmLb0hI=";
> +      revert = true;
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/borgbackup/borg/commit/cc0ad321dc32b78ce2f2f625ae91040fddf3fd8c.patch";
> +      hash = "sha256-kM9TfjMJkmGr3XZGB85HpcwuBJV8Y/vHEGnlDMUhKso=";
> +      revert = true;
> +    })

Ah, and so the key difference is in 
https://github.com/borgbackup/borg/blob/c29d4a096bba4018e14208b54fe24bdc886f4f3d/src/borg/hashindex.pyx#L123-L128

- given a `str`, it's used as a pathname to `with open(path, 'wb') as fd:`, and the `fd` object will be closed before ChunkIndex.write returns. That close will implicitly flush.
- Given anything else (some kind of file object), the write goes to the existing file object, which might have some buffering in its implementation and not have flushed to the filesystem yet.

I don't think `fsync` should relevant - this doesn't care if the data is safe at rest on the physical medium. But `flush` is - it definitely matters whether or not cpython has actually made the relevant `write` syscall yet, or whether it's just spooling in-process.
