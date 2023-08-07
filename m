From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use standard mktexlsr instead of mktexlsr.pl
Date: Mon, 07 Aug 2023 16:11:24 +0000
Message-ID: <247738.r1565710684@nixpkgs.nixlore.dev>
In-Reply-To: <247738@nixpkgs.nixlore.dev>
References: <247738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247738#pullrequestreview-1565710684
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a reason why not. This should be slightly more correct :).

Apparently the license-test no longer passes as 5ecc48b8fffc2e38a1603c4f11f8dafb021eb714 removed the fake "core" container (and hence gpl2), which changes the licenses of the smaller schemes:

```
error: builder for '/nix/store/01d1dvqk2k5x6pjp9qgwilfjqj8yrm5x-texlive-test-license.drv' failed with exit code 1;
       last 10 log lines:
       >
       > license info for scheme-infraonly is incorrect! Note that order is enforced.
       > saved: [ gpl2 lgpl21 ]
       > correct: [ lgpl21 ]
       >
       >
       > license info for scheme-minimal is incorrect! Note that order is enforced.
       > saved: [ free gpl1Only gpl2 gpl2Plus knuth lgpl21 lppl1 lppl13c mit ofl publicDomain ]
       > correct: [ free gpl1Only gpl2Plus knuth lgpl21 lppl1 lppl13c mit ofl publicDomain ]
```

Apparently @ofborg never ran the texlive tests in the other PR and no one noticed.
