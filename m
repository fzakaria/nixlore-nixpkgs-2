From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Thu, 28 Oct 2021 10:29:50 +0000
Message-ID: <143097.c953717549@nixpkgs.nixlore.dev>
In-Reply-To: <143097@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-953717549
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To my knowledge we could also reproduce (consistently even) with tmpfs and ext4. Edit: On Linux
> 
> That would be very surprising. A minimal reproducer would be exceptionally useful
> 

After further thought and investigation with the help of others I strongly believe this to be a misattribution. Identifying the root cause in the case of peertube was difficult because of the unclear error message and strange reproducibility. I believe we downloaded dependencies from peertube from the so-called binary cache (which likely has zfs-backed builders) one of which was esbuild the actual broken derivation. So this issue is pretty surely not actually on ext4/tmpfs. I'm sorry for causing confusion.
