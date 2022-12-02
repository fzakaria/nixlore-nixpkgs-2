From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: add darwin support
Date: Fri, 02 Dec 2022 20:41:02 +0000
Message-ID: <204166.c1335823593@nixpkgs.nixlore.dev>
In-Reply-To: <204166@nixpkgs.nixlore.dev>
References: <204166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204166#issuecomment-1335823593
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like pmbootstrap tests really require sudo, otherwise:

```
RuntimeError: Can't find sudo or doas required to run pmbootstrap. Please install sudo, doas, or specify your own sudo with the PMB_SUDO environmental variable.
```

I actually doubt pmbootstrap is functional on Darwin, as it relies heavily on chroot IMHO. If it does work well, maybe it would be okay to add something like that about Darwin?

```
preCheck = lib.optionalString stdenv.isDarwin ''
  export PMB_SUDO=/usr/bin/sudo
'';
```
