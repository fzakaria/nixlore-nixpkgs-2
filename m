From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Mon, 27 Mar 2023 21:35:31 +0000
Message-ID: <223446.c1485892115@nixpkgs.nixlore.dev>
In-Reply-To: <223446@nixpkgs.nixlore.dev>
References: <223446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223446#issuecomment-1485892115
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the build log:
```
#   Failed test 'valid TIFF created'
#   at t/131_save_tiff.t line 44.
#                   'test.tif TIFF 70x46 70x46+0+0 8-bit sRGB 10024B 0.000u 0:00.000
# '
#     doesn't match '(?^:test.tif TIFF 70x46 70x46\+0\+0 8-bit sRGB [7|9][.\d]+K?B)'
```

What the heck is that `[7|9]` meant to do? This test would pass if the reported size of the TIFF starts with a 7, a 9, or a pipe character, and fails otherwise? Surely this is an upstream gscan2pdf issue.

@pacien
