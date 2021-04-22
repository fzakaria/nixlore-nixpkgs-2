From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 22 Apr 2021 02:54:20 +0000
Message-ID: <116365.c824500498@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-824500498
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it freezes while building documentation. The last log line is for `algebra.lib`, but that's complete, so I assume it hangs in `assprimeszerodim.lib`, which is where we were getting vspace segfaults before. I am tempted to just disable vspace on aarch64 to see what happens: https://github.com/collares/nixpkgs/commit/6aafc7aac317aab1686f5653cfa951b7442a1768

Some information: "vspace is a C++ library designed to allow processes in a multi-process environment to interoperate via mmapped shared memory. The library provides facilities for shared memory allocation and deallocation, shared mutexes, semaphores, queues, lists, and hash tables." Disabling vspace disables concurrency in a small amount of Singular libraries. Those libraries will still work with no change in functionality.
