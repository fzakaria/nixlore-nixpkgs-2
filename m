From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Tue, 03 Oct 2023 23:04:36 +0000
Message-ID: <258857.c1745860824@nixpkgs.nixlore.dev>
In-Reply-To: <258857@nixpkgs.nixlore.dev>
References: <258857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258857#issuecomment-1745860824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this has the side-effect that we'd also fix https://nvd.nist.gov/vuln/detail/CVE-2023-5156

Our current `master`-branch glibc expression is not affected by CVE-2023-5156.

The bug which causes CVE-2023-5156 was introduced in an attempt to fix CVE-2023-4806.  The latter CVE (CVE-2023-4806) only affects a very small class of custom NSS plugins that implement `nss_gethostbyname2_r` but don't implement `nss_gethostbyname3_r`.  NixOS uses `nscd`, which does implement `nss_gethostbyname3_r`.  It's also not clear that CVE-2023-4806 is exploitable.
