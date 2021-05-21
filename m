From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Fri, 21 May 2021 05:15:23 +0000
Message-ID: <123298.c845659329@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-845659329
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to update the packaging for nyxt and tried this out, but it didn't build for me. Looks like a 10.12 SDK issue?:

```
 nix build ".#webkitgtk"
```

```
error: builder for '/nix/store/c1izv846xdlw5k43abls9xw6b2ys0dzq-webkitgtk-2.32.1.drv' failed with exit code 1;
       last 10 log lines:
       > #if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
       >                    ^
       > DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
       > #if OS(DARWIN) && TARGET_OS_TV
       >                   ^
       > DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
       > #if OS(DARWIN) && TARGET_OS_WATCH
       >                   ^
       > 3 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/c1izv846xdlw5k43abls9xw6b2ys0dzq-webkitgtk-2.32.1.drv'.
```
