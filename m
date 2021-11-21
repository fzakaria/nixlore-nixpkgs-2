From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sun, 21 Nov 2021 04:15:43 +0000
Message-ID: <145506.c974752827@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974752827
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results from more testing:

- 4 GB board, U-Boot from master (proprietary RAM training), `sudo memtester 2G`: no memtester errors, but several kernel NULL pointer dereferences and oopses, and eventually encountered a kernel panic and locked up.
- 2 GB board, U-Boot from my branch (upstream RAM training), `sudo memtester 1G`: no issues whatsoever after a few hours.

I'll do a run with the  2 GB board and proprietary RAM training to complete the set, but this seems to mean one of these:
- My 4 GB board has issues.
- 4 GB support never worked properly (which seems unlikely).
