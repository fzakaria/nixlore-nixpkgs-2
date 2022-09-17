From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 17 Sep 2022 07:36:46 +0000
Message-ID: <189977.c1250021511@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1250021511
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to Swift 5.7.

This highlighted some issues with static linking that are now fixed. I also install clang in swift-unwrapped, because swift now uses some (optional) functionality not in upstream (index while building), but that clang is otherwise hidden behind the wrapper.

The new swift-driver is working and the default on this branch (like upstream), but I still need to add the lldb build for the repl.

Also: I modified some `propagatedBuildInputs` to use `wrapProgram` instead.
