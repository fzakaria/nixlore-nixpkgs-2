From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Thu, 04 Feb 2021 03:05:47 +0000
Message-ID: <109370.c772992190@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-772992190
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if package A adds an advice and package B requires package A, then the trampoline will (sometimes?) be compiled when installing package B.

~This could be solved by appending package A's `native-lisp` directory after package B's in `comp-eln-load-path`, as the first *writable* directory is chosen from that list for .eln output, but all entries *should* be searched for .eln input. I'll give it a shot and see if that fixes the issue.~
