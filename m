From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 06 Feb 2022 00:15:56 +0000
Message-ID: <122420.c1030718807@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1030718807
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An open question is what we do with the error handling:

https://opensource.apple.com/source/Libc/Libc-167/gen.subproj/telldir.c.auto.html

can fail if malloc() fails.

- 1) Is the whole dentry then invalid and we return -1 for readdir() itself?
- 2) Do we keep the error checking code when using a dentry->d_seekoff that we already have in place?
- If we do 2), do we need to add a check to codir.c as well?

Besides that we need to update the comments. Let me know if tests pass for you as well @willcohen.

Thanks,

Fabian
