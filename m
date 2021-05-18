From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Tue, 18 May 2021 18:14:37 +0000
Message-ID: <123561.c843415781@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-843415781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packages which have compiled extensions (where I think testing in $out makes the most sense), I think I have to include logic to prepend `$out/${python.sitePackages}` to `PYTHONPATH` (or do I cd into it? Don't remember, there's many such packages). We should probably do something similar for the testing hooks, and expose an option to disable it.
