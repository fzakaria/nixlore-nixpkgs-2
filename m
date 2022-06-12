From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] poetry: mark insecure
Date: Sun, 12 Jun 2022 23:29:25 +0000
Message-ID: <176791.c1153322090@nixpkgs.nixlore.dev>
In-Reply-To: <176791@nixpkgs.nixlore.dev>
References: <176791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176791#issuecomment-1153322090
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the problem lies with how things are packaged in this case. This particular CVE was fixed urllib3 1.26.5, which reached master on 2021/07/04 and was backported to release-21.11 the same day.

The poetry package OTOH was fixed only fixed on master on 2022-06-05, which may be problematic.

Part of the problem is that upstream still locks to 1.25.11 in the latest release, and poetry2nix will blindly follow that statement. https://github.com/python-poetry/poetry/blob/1.1.13/poetry.lock#L1028-L1034 

This problem is also very telling: https://github.com/NixOS/nixpkgs/pull/176313#issuecomment-1146846259

But whether these CVEs cause actual vulnerabilities is hard to tell without diving into the individual codepaths where they are used.

Bumping the package just to be safe is the correct move in such a scenario. If we can't do that safely marking things as vulnerable is a valid option.
