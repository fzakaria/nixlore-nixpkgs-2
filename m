From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sat, 22 May 2021 08:44:44 +0000
Message-ID: <122420.c846376368@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846376368
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tarik02 Thanks, this seems to fix 9p2000.L :+1:
@mroi: Could you include Tarik02's suggestion in the patch set?

`ls -l` shows some warnings, but probably negligible.

```console
root@lima-default:/tmp/lima# touch foo
root@lima-default:/tmp/lima# ls -l foo
ls: foo: Network dropped connection on reset
-rw-r--r-- 1 root root 0 May 22 08:43 foo
```

strace: `lgetxattr("foo", "security.selinux", 0x5592204c68d0, 255) = -1 ENETRESET (Network dropped connection on reset)`
