From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Sun, 15 May 2022 14:23:31 +0000
Message-ID: <107251.r973177179@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#pullrequestreview-973177179
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-shell -p gnutar` that the expected environment variable is set and behaves as expected:

```
$ tar -c -f foo.tar foo.txt
$ tar -v --list -f ./foo.tar
tar: Option --mtime: Treating date '@315532800' as 1980-01-01 01:00:00
-rw-r--r-- 0/0               0 1980-01-01 01:00 foo.txt
```

That 01:00 was suspicious to me: 315532800 is 1:00am in my timezone, so this is correct only assuming tar takes into account the current timezone when listing (not creating) the archive. I checked, and this is luckily the case: I switched timezones and the printed timestamp 'changed along' with it. So all good AFAICS :+1:

Reviewed-by: raboof <raboof@users.noreply.github.com>
