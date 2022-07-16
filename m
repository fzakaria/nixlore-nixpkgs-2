From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: service is not marked as failed even when process panics/dies
Date: Sat, 16 Jul 2022 11:09:44 +0000
Message-ID: <181713.c1186154782@nixpkgs.nixlore.dev>
In-Reply-To: <181713@nixpkgs.nixlore.dev>
References: <181713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181713#issuecomment-1186154782
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I haven't yet found documentation for syncthing exit codes

https://manpages.ubuntu.com/manpages/bionic/man1/syncthing.1.html#exit%20codes

```
       0      Success / Shutdown

       1      Error

       2      Upgrade not available

       3      Restarting

       4      Upgrading

       Some of these exit codes are only returned when running without a  monitor  process  (with
       environment  variable  STNORESTART  set).  Exit codes over 125 are usually returned by the
       shell/binary loader/default  signal  handler.  Exit  codes  over  128+N  on  Unix  usually
       represent  the  signal  which caused the process to exit. For example, 128 + 9 (SIGKILL) =
       137.
```

EDIT: I linked to an old version, but newer ones have the same exit codes: https://manpages.ubuntu.com/manpages/jammy/man1/syncthing.1.html#exit%20codes
