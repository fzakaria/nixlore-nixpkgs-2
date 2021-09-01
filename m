From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Half-Life: Seg-fault
Date: Wed, 01 Sep 2021 09:07:05 +0000
Message-ID: <136352.c910089565@nixpkgs.nixlore.dev>
In-Reply-To: <136352@nixpkgs.nixlore.dev>
References: <136352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136352#issuecomment-910089565
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/host/usr/lib32/:/run/host/usr/lib32/steam-runtime/lib/i386-linux-gnu/:/run/host/usr/lib32/steam-runtime/usr/lib/i386-linux-gnu/"` to `hl.sh` and solved the dll issues, but the game still crashes.

so I suspect that was a red herring...

```
assert_20210901210442_1.dmp[363387]: Uploading dump (out-of-process)
/tmp/dumps/assert_20210901210442_1.dmp
>>> Adding process 363386 for game ID 70
assert_20210901210442_1.dmp[363387]: Finished uploading minidump (out-of-process): success = yes
assert_20210901210442_1.dmp[363387]: response: Discarded=1
assert_20210901210442_1.dmp[363387]: file ''/tmp/dumps/assert_20210901210442_1.dmp'', upload yes: ''Discarded=1''
```

and I'm not sure how to keep core-dumps around to debug them locally...
