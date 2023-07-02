From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Sun, 02 Jul 2023 08:33:06 +0000
Message-ID: <240660.c1616451065@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1616451065
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I right in guessing that this is better than just increasing the test timeout because it increases parallelism?
> 
> Has it been submitted upstream? Each patch we add without upstreaming adds extra work on updates forever.

This has not been submitted upstream and probably should not. Splitting the test was mentioned in: https://github.com/AcademySoftwareFoundation/openexr/pull/807#issuecomment-671614642. It should help here, since instead of running all the tests in `OpenEXR.IlmImf` with a timeout of 1500 seconds, this PR splits `OpenEXR.IlmImf` into smaller test sets, with each subtest having its own 1500 second timeout.

How would you increase the test timeout without introducing a patch?
