From: "Kamilcuk" <Kamilcuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnss_sss.so.2` where needed.
Date: Fri, 16 Feb 2024 11:49:31 +0000
Message-ID: <230110.c1948247644@nixpkgs.nixlore.dev>
In-Reply-To: <230110@nixpkgs.nixlore.dev>
References: <230110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230110#issuecomment-1948247644
X-GitHub-Login: Kamilcuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I am using AlmaLinux9.2 with nix single-user installation. The system is connected to active directory via LDAP using sssd configuration. The problem is that glibc is not able to find libnss_sss.so, so it is not able to resolve users correctly. This affects a big number of any utilities that try to do it, starting from `id`, `ps`, through `htop`, `glances`, and finally: `ssh` is unusable and just exits with `No user exists for uid 11021`.

```
$ id -nu
id: cannot find name for user ID 11021
11021
```

Pre-loading host libnss_sss.so works:

```
$ LD_PRELOAD=/usr/lib64/libnss_sss.so.2 id -nu
kcukrowski
```

Pre-loading nix libnsss_sss.so works:

```
$ LD_PRELOAD=~/.nix-profile/lib/libnss_sss.so.2 id -nu
kcukrowski
```

Just adding the path to libnsss_sss for the linker to find it works:

```
$ LD_LIBRARY_PATH=~/.nix-profile/lib id -nu
kcukrowski
```

It would be great if utilities that depend on glibc would be able to find the library. How to solve such problem? Thanks.
