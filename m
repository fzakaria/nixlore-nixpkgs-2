From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Fri, 18 Nov 2022 09:54:27 +0000
Message-ID: <192447.c1319777286@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1319777286
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the opposite: previous `-l` behaviour frequently prevented processes from spawning too aggressively because loadavg as a metric is laggy to report load on the system. One second I had 90 processes running, another i had 8. I have 16-CPU machine and am using `--max-jobs 4 --cores 16` to get a reasonable utilisation. Ideally I want 16 parallel running processes, but I can leave with 64 worst case.

I find `system` end-to-end builds faster without `-l`.
