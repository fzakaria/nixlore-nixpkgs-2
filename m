From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Sun, 17 Jul 2022 00:27:37 +0000
Message-ID: <181543.c1186350878@nixpkgs.nixlore.dev>
In-Reply-To: <181543@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1186350878
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor @AndersonTorres this is ready for another review

### Additional notes:
- Included patch for osx support
- Set `--with-ccffile=/dev/null" "--with-cffile=/dev/null"` so the default location wouldnt be `$out/etc/conserver.cf` or `$out/etc/console.cf` since a config is up to the user and can be passed with `-C`
- Added support for the common configuration flags. Note that `--with-uds` and `--with-ipv6` configurations are mutually exclusive. Which is hinted in `INSTALL` :
```
--with-uds will cause the client and server to use

unix domain sockets for their communication, eliminating the

tcp communication they normally do (which means --with-master and

--with-port are not used).
```
Trying to enable both fails the build with:
```
group.c:5301:42: error: 'lstn_port' undeclared (first use in this function)                                                                                                                                          5301 |         Error("Spawn(): listen(%s): %s", lstn_port.sun_path,                                      
      |                                          ^~~~~~~~~                                                                                                                                                          
group.c:5301:42: note: each undeclared identifier is reported only once for each
```
Which seems to be desired based on:  https://github.com/bstansell/conserver/blob/31bdc9b4dd070b9d2e0d755de21f564d583ff084/conserver/group.c#L5030-L5039

- Kept `doCheck = false` due to exiting test cases failing https://github.com/bstansell/conserver/blob/3cec1dde71e76e271e3977156cf6b1e53070ad5e/test/dotest#L76-L98:

```
running tests
check flags: SHELL=/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash VERBOSE=y test
( cd test && ./dotest ) || exit 1
starting conserver...pid 3463
executing test #1...failed (diffs in test1.diff)
executing test #2...failed (diffs in test2.diff)
executing test #3...failed (diffs in test3.diff)
executing test #4...failed (diffs in test4.diff)
executing test #5...succeeded
moving in second config file
executing test #6...failed (diffs in test6.diff)
executing test #7...failed (diffs in test7.diff)
executing test #8...failed (diffs in test8.diff)
executing test #9...failed (diffs in test9.diff)
executing test #10...succeeded
executing test #11...succeeded
executing test #12...succeeded
executing test #13...succeeded
executing test #14...succeeded
executing test #15...succeeded
make: *** [Makefile:36: test] Error 1
```
If anyone has ideas how to take a look at those tests during the build Im all ears, I cant see to figure out a way to inspect them when the build fails.
