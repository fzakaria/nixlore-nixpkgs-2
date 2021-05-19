From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.0.6 -> 4.1.3
Date: Wed, 19 May 2021 21:23:47 +0000
Message-ID: <121893.c844484521@nixpkgs.nixlore.dev>
In-Reply-To: <121893@nixpkgs.nixlore.dev>
References: <121893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121893#issuecomment-844484521
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lourkeur This broke xpra for me. When I do `xpra start :10`, I get the following in xpra logs:

```
(EE)
Fatal server error:
(EE) Unrecognized option:

(EE)
(EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
(EE)
2021-05-19 14:20:48,026
2021-05-19 14:20:48,026 Xvfb command has terminated! xpra cannot continue
2021-05-19 14:20:48,026  if the display is already running, try a different one,
2021-05-19 14:20:48,026  or use the --use-display flag
2021-05-19 14:20:48,026  full command: /nix/store/x5gi8j2gx7qn61za1lh5nhw23m1ir554-xorg-server-1.20.11/bin/Xorg \
    -noreset -novtswitch -nolisten tcp +extension GLX \
    +extension RANDR +extension RENDER -auth $XAUTHORITY \
    -logfile ${XPRA_LOG_DIR}/Xorg.${DISPLAY}.log \
    -configdir ${XDG_RUNTIME_DIR}/xpra/xorg.conf.d/$PID \
    -config \
    /nix/store/w9b9gjyp4d0yj6i9s15lrg74cgp2r438-xpra-4.1.3/etc/xpra/xorg.conf
2021-05-19 14:20:48,026
```

The reason seems to be that the entire argument string with line breaks is passed in as a single argument to Xorg.
