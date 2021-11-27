From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Sat, 27 Nov 2021 10:58:37 +0000
Message-ID: <146384.c980540488@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-980540488
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duzun sounds good. Also, just in case you're not aware, if you are using suspend or hibernate, technically, you should set the cache_mode to 'none' during suspend/hibernate. This is because apparently you're not meant to write anything to any disk during resume and if not in 'none' then even a read from the underlying hdd can cause a write to the sdd. See https://bcache.evilpiepirate.org/FAQ/

There doesn't seem to be any proper support for this in NixOS that I can find. So I've hacked my own up:

```nix
  environment.etc."systemd/system-sleep/bcache.sh" = {
    mode = "0540";
    text = ''
#! /bin/sh

OP="$1"

if [ "$OP" = "pre" ]; then
   for cache in /sys/block/bcache*; do
     echo "Putting $cache into cache_mode = none"
     echo none > $cache/bcache/cache_mode
   done

   echo "All bcache block devices set to cache_mode = none"

elif [ "$OP" = "post" ]; then
   for cache in /sys/block/bcache*; do
     echo "Putting $cache into cache_mode = writethrough"
     echo writethrough > $cache/bcache/cache_mode
   done

   echo "All bcache block devices set to cache_mode = writethrough"

fi
'';
  };
```
