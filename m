From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 01:53:45 +0000
Message-ID: <165020.c1073412765@nixpkgs.nixlore.dev>
In-Reply-To: <165020@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#issuecomment-1073412765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I can't figure out how to suggest specific changes.

Please consider the changes found in the topmost commit of this branch:

https://github.com/a-m-joseph/nixpkgs/tree/mic92-fix-platforms

A lot of the messiness here is because nixpkgs treats gnu 5-tuples as 4-tuples, and mixes up the libc with the abi.  So we have a lot of code duplication where adding an abi means you have to add it multiple times, once for each libc.
