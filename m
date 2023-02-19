From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Sun, 19 Feb 2023 23:21:57 +0000
Message-ID: <217216.c1436128647@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1436128647
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I should've tested that a pure environment (weirdly enough even in a pure shell I always have GCC available), but I can repro that in docker.

I checked out the code and there is some caching support so it doesn't recompile at every run,  but it would require some code changes for this not to be a giant hack.

The binary is really made as a development tool to write the grammar themselves, so I understand the decisions made to compile things just in time. It does set a preprocessor definition so that the grammars can change their behaviour when running inside their CLI, for example.
