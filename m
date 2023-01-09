From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a warning if no binary is contained in something added in PATH.
Date: Mon, 09 Jan 2023 10:10:29 +0000
Message-ID: <209860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209860
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just lost 2 hours to debug a program because I used:
```
qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}'' ];
``` 
instead of
```
qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}/bin'' ];
```
so the program would pick instead the python from the host, without the required dependencies.

It would be great to display a warning if a script adds a PATH via a wrapper that contains no binary. 

### Steps To Reproduce

Wrap any program with an invalid `--prefix PATH` as shown above.

### Maintainers

Pinging the last two people that modified https://github.com/NixOS/nixpkgs/commits/master/pkgs/build-support/setup-hooks/make-wrapper.sh
@ncfavier @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209860
