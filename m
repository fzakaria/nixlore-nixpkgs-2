From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Fri, 19 Nov 2021 09:20:57 +0000
Message-ID: <144010.c973896789@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-973896789
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're once again right (I'm still getting used to all the nix build managers).
The `PREFIX` variable I'm referring to is used to set the [installation prefix](https://waf.io/apidocs/tools/gnu_dirs.html), and by default is `/usr/local`.
I thought I would have to set it to the derivation output folder to fix the path to the configuration files, but the `wafHook` already does that for us using the `--prefix` argument. 
My last change is redundant, I'll remove it.

After that everything should be fixed.
