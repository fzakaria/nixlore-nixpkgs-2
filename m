From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.opt-einsum: 3.2.1 -> 3.3.0
Date: Fri, 31 Jul 2020 09:18:21 +0000
Message-ID: <93907.c667024463@nixpkgs.nixlore.dev>
In-Reply-To: <93907@nixpkgs.nixlore.dev>
References: <93907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93907#issuecomment-667024463
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like 3.2.1 is broken in the latest nixpkgs-unstable, but I can build 3.3.0.

```
builder for '/nix/store/xmhxh0hrf1qgznmvav8m59dalj7a2zra-python3.7-opt_einsum-3.2.1.drv' failed with exit code 1; last 10 log lines:
      
          # If no optimization, run pure einsum
          if optimize is False:
              if specified_out:
                  kwargs['out'] = out
  >           return c_einsum(*operands, **kwargs)
  E           ValueError: order must be one of 'C', 'F', 'A', or 'K' (got 'W')
  
  /nix/store/1ddc4m9alb8av6mba0vhn8yv62z9w5si-python3.7-numpy-1.19.0/lib/python3.7/site-packages/numpy/core/einsumfunc.py:1350: ValueError
  ============= 1 failed, 5660 passed, 155 skipped in 22.75 seconds ==============
```
