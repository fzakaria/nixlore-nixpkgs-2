From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fix CLI clamav programs not finding configuration files
Date: Thu, 19 May 2022 13:41:14 +0000
Message-ID: <173619.c1131707744@nixpkgs.nixlore.dev>
In-Reply-To: <173619@nixpkgs.nixlore.dev>
References: <173619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173619#issuecomment-1131707744
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT:
Ah, from `clamdscan --help`, the `--fdpass` option fixes it.
```
    --fdpass                           Pass filedescriptor to clamd (useful if clamd is running as a different user)
    --stream                           Force streaming files to clamd (for debugging and unit testing)
```
```
/tmp at 14:44:15 zsh
❯ clamdscan --fdpass hello.txt
/tmp/hello.txt: OK

----------- SCAN SUMMARY -----------
Infected files: 0
Time: 0.000 sec (0 m 0 s)
Start Date: 2022:05:19 14:44:16
End Date:   2022:05:19 14:44:16
```
-------

For some reason, `clamdscan` is unhappy about being able to access files, I suspect this is due to running under the `clamav` user maybe? But creating a file under the `clamav` user (still in `/tmp`) has the same problem.
```
❯ echo 'Hello, world' > hello.txt

/tmp at 14:39:02 zsh
❯ clamdscan hello.txt
/tmp/hello.txt: File path check failure: No such file or directory. ERROR
/tmp/hello.txt: File path check failure: No such file or directory. ERROR

----------- SCAN SUMMARY -----------
Infected files: 0
Total errors: 2
Time: 0.000 sec (0 m 0 s)
Start Date: 2022:05:19 14:39:03
End Date:   2022:05:19 14:39:03

/tmp at 14:39:03 ✖ 2 zsh
❯ clamdscan --stream hello.txt
/tmp/hello.txt: OK

----------- SCAN SUMMARY -----------
Infected files: 0
Time: 0.000 sec (0 m 0 s)
Start Date: 2022:05:19 14:39:05
End Date:   2022:05:19 14:39:05
```
