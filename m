From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Sun, 14 Mar 2021 04:13:55 +0000
Message-ID: <114196.c798829868@nixpkgs.nixlore.dev>
In-Reply-To: <114196@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#issuecomment-798829868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two security vulnerabilities in libtiff before 4.2.0. We therefore need to backport those fixes.

- CVE-2020-35523
  https://gitlab.com/libtiff/libtiff/-/merge_requests/160
  > An integer overflow flaw was found in libtiff that exists in the tif_getimage.c file. This flaw allows an attacker to inject and execute arbitrary code when a user opens a crafted TIFF file. The highest threat from this vulnerability is to confidentiality, integrity, as well as system availability.

- CVE-2020-35524
  https://gitlab.com/libtiff/libtiff/-/merge_requests/159
  > A heap-based buffer overflow flaw was found in libtiff in the handling of TIFF images in libtiff's TIFF2PDF tool. A specially crafted TIFF file can lead to arbitrary code execution. The highest threat from this vulnerability is to confidentiality, integrity, as well as system availability.
