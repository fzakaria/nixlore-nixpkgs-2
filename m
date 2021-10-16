From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapped clang binaries do not generate UUIDs
Date: Sat, 16 Oct 2021 16:38:14 +0000
Message-ID: <141838.c944949760@nixpkgs.nixlore.dev>
In-Reply-To: <141838@nixpkgs.nixlore.dev>
References: <141838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141838#issuecomment-944949760
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be so surprised if this was intentionally disabled for reproducible builds. You can view the flags that are added by nixpkgs's wrapper to clang by setting NIX_DEBUG=1. I suppose you should spot the culprit flag rather easily and then by grepping for this flag in nixpgks you can find the corresponding shell script (unfortunately, cc-wrapper is composed of a large collection of scripts scattered all over the place). You will then see if there is an environment variable that you can set to disable this behavior.
