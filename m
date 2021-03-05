From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add response file support when compiling with clang
Date: Fri, 05 Mar 2021 17:24:05 +0000
Message-ID: <112449.c791564230@nixpkgs.nixlore.dev>
In-Reply-To: <112449@nixpkgs.nixlore.dev>
References: <112449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112449#issuecomment-791564230
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does macOS reserves a smaller stack for arguments compared to Linux? Is the motivation to only do this for clang that we use clang on macOS?

I think the main issue is ARG_MAX is a lot smaller on macOS. You can hit this on Linux too in some cases with GHC which can create a really long argument list.
