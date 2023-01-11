From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] marksman: init at 2022-12-28
Date: Wed, 11 Jan 2023 07:44:42 +0000
Message-ID: <209836.c1378351450@nixpkgs.nixlore.dev>
In-Reply-To: <209836@nixpkgs.nixlore.dev>
References: <209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209836#issuecomment-1378351450
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backporting fails for me
>
> ```
> error: Function called without required argument "testVersion" at /home/onny/.cache/nixpkgs-review/pr-209836-1/nixpkgs/pkgs/development/tools/marksman/default.nix:6
> ```
Are you sure you're using correct `<nixpkgs>`? This branch builds successfully for me. Also CI is green.

But looks like my usage of `testVersion` is incorrect anyway. It was added to aliases in 250ef1ff392b938415726a9331a30012573efaea, but I'm not sure if it was available as top-level attr earlier. Can you test #210168?
