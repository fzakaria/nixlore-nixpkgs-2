From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 15:11:41 +0000
Message-ID: <100655.c770397283@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770397283
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just found something rather weird. If I run:

```sh
steam-run ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/run ldconfig --print-cache
```

where `steam-run` wraps the command in Steam's environment, I get:

```
ldconfig: mmap of cache file failed.
: No such device
```

Furthermore, this:

```sh
steam-run ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/run ldconfig
```

yields

```
ldconfig: Renaming of /run/current-system/sw/etc/ld.so.cache~ to /run/current-system/sw/etc/ld.so.cache failed: Is a directory
```

which seems to indicate pressure-vessel is mounting a directory in there?

I can also confirm that inside the environment, `/etc/ld.so.cache` is soldier's cache, as

```sh
steam-run ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/run ldconfig -C /etc/ld.so.cache --print-cache
```

and

```sh
ldconfig -C ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/soldier/files/etc/ld.so.cache --print-cache
```

give me the same paths.
