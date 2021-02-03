From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libvirt: add patch for CVE-2020-25637
Date: Wed, 03 Feb 2021 18:03:56 +0000
Message-ID: <111708.c772707630@nixpkgs.nixlore.dev>
In-Reply-To: <111708@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708#issuecomment-772707630
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first 3 patches apply cleanly and fetchpatch would work for them.
The 4th patch required resolving a merge conflict, which the upstream report notes had [no implications for the cve](https://bugzilla.redhat.com/show_bug.cgi?id=1881037#c3). The merge conflict was just replacing `g_strfeev` with `virStringListFree` in one place near the patched line.

Should I switch the first 3 to fetchpatch and keep the 4th checked in? Should I leave them all checked in for consistency? Should I add a note that the 4th suffered from a merge conflict?
