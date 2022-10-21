From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add support for aarch64-darwin
Date: Fri, 21 Oct 2022 14:24:45 +0000
Message-ID: <196930.c1287040483@nixpkgs.nixlore.dev>
In-Reply-To: <196930@nixpkgs.nixlore.dev>
References: <196930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196930#issuecomment-1287040483
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would think this change doesn't have any changes in the build products so I could try this patch on top of the release branch and check for differences. It turns out that there are a few non-reproducibility issues in the build related to timestamps and ordering of items in the zip and jar files and the listings of files by license. Still, by using `unzip -lqv`, which includes the CRC32 for each file, using `sed -e 's/[0-9][0-9]-[0-9][0-9]-[0-9][0-9][0-9][0-9] [0-9][0-9]:[0-9][0-9]/00-00-0000 00:00/'` to clear the impure timestamps, and `sort -k8` to sort the listings by filename, nearly all the class files were the same. I believe the exceptions were generated code (e.g. from antlr grammars) that may have had timestamps or non-deterministic ordering of members.

I'd like to submit a further fix to try and improve the reproducibility of the build, probably as a separate PR. Are there any guides, tools, and/or advice for making JAR and ZIP files with good reproducibility?
