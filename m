From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Thu, 20 Jul 2023 05:04:51 +0000
Message-ID: <244331.c1643197702@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-1643197702
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very certain it's due to the corutils upgrade. There are even mentions of relevant things in the changelog:
https://lists.gnu.org/archive/html/coreutils-announce/2023-04/msg00000.html
```

  cp --reflink=auto (the default), mv, and install
  will again fall back to a standard copy in more cases.
  Previously copies could fail with permission errors on
  more restricted systems like android or containers etc.
  [bug introduced in coreutils-9.2]

  cp --recursive --backup will again operate correctly.
  Previousy it may have issued "File exists" errors when
  it failed to appropriately rename files being replaced.
  [bug introduced in coreutils-9.2]

```
