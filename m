From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Wed, 15 Nov 2023 22:36:12 +0000
Message-ID: <260161.c1813374737@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1813374737
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I got this warning:
> 
> ```
> /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> Warning: Option 'EnableAllSecurityServices' is deprecated and might be removed in a future release. Please refer to the GraalVM release notes.
> ```
> 
> But this was after `native-image` already started to build, so I assume this is the same issue as [oracle/graal#7502](https://github.com/oracle/graal/issues/7502) and need to be fixed upstream.

To explain in more details why I think this is an upstream issue: I don't get the same `warning: setlocal` in the initial part of the build, only when the build starts that I get this warning.

So what I assume `native-image` is doing:
- Running the CC (C Compiler) inside a shell with clean environment
- We see the `bash: warning: setlocale`, because this shell couldn't set the proper locale thanks to missing environment variables (e.g.: `LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive"`)
- Since this shell environment has no environment variables (at least, not the environment variables that we need), this ends up breaking macOS compilation and locale (Unicode) support in Linux

Not sure why it works in GraalVM itself though yet. This is all really strange.
