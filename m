From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Sat, 20 Aug 2022 14:01:50 +0000
Message-ID: <184826.c1221320384@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1221320384
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can have an option to opt out of these two paths for now

There are, but are hidden: `environment.usrbinenv` and `environment.binsh`. The former can change and also disable the impurity, the latter can't.

> /bin/sh is required by glibc thus may need some workarounds.

I would patch libc to use dash or runtimeShell. I don't know why this has [never](https://github.com/NixOS/nixpkgs/issues/1424) been done, probably there are reasons.

> While we should be able to match on /bin/sh and /usr/bin/env, we probably would need to take care of parsing the rest of the line, to handle command arguments, no?

No, I think the kernel just calls the interpreter who will then parse the shebang on is own.

> Can we guarantee the binfmt registrations happen early enough, before any scripts with shebangs are executed?

I don't think any script in NixOS, or Nixpkgs in general, refers to /bin/sh explicitely. I'll have to try, but
the real concern should be the `system()` function. The binfmt has no effect on it and it libc needs to be patched.
