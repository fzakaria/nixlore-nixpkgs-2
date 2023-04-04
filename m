From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 04 Apr 2023 10:34:43 +0000
Message-ID: <178717.c1495731662@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1495731662
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also really like to run some simple benchmarks because I don't have a very concrete understanding of how much of an issue this `mkLayer` is right now, and how much this change improves it

I haven't done a serious benchmark yet. The reason why it helps is:
*   `mkLayer` produces a package by copying all the files in the output path of packages in `contents` into its own output path.
*   What `buildImage` needs is only a list of store paths of `contents` and their run-time dependencies (made with `writeReferencesToFile`), making the files `mkLayer` copies useless.
*   `writeMultipleReferencesToFile` simply dump the list of store paths to its output file, preventing the redundant copying.

When dealing with large packages like `root` (CERN ROOT, a C++ data analysis framework), the use of `mkLayer` doubles the image build time and the disk space usage.
