From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: add patch for CVE-2021-3781
Date: Sat, 11 Sep 2021 03:24:00 +0000
Message-ID: <137343.c917329342@nixpkgs.nixlore.dev>
In-Reply-To: <137343@nixpkgs.nixlore.dev>
References: <137343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137343#issuecomment-917329342
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ghostscript.com/CVE-2021-3781.html

SECURITY ADVISORY SEPTEMBER 9, 2021 - CVE-2021-3781
Synopsis: The file access protection built into Ghostscript proved insufficient for the "%pipe%" PostScript device, when combined with Ghostscript's requirement to be able to create and control temporary files in the conventional temporary file directories (for example, "/tmp" or "/temp). This exploit is restricted to Unix-like systems (i.e., it doesn't affect Windows). The most severe claimed results are only feasible if the exploit is run as a "high privilege" user (root/superuser level) \u2013 a practice we would discourage under any circumstances.

Resolution: The solution involves including the device specifier string ("%pipe%") in the permissions checking, meaning the entire file name string is validated, rather than (as before) only the sub-string following the device specifier.

We are not issuing a patch release at this time, as this fix will be included with the official Ghostscript/GhostPDL 9.55.0 release, which is expected by the end of September.

Impacted Product Releases:

Ghostscript/GhostPDL 9.50
Ghostscript/GhostPDL 9.52
Ghostscript/GhostPDL 9.53.3
Ghostscript/GhostPDL 9.54.0
