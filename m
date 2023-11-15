From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Wed, 15 Nov 2023 22:26:08 +0000
Message-ID: <260161.c1813360265@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1813360265
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got this warning:
```
/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Warning: Option 'EnableAllSecurityServices' is deprecated and might be removed in a future release. Please refer to the GraalVM release notes.
```
But this was after `native-image` already started to build, so I assume this is the same issue as https://github.com/oracle/graal/issues/7502 and need to be fixed upstream.
