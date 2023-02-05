From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sun, 05 Feb 2023 12:20:29 +0000
Message-ID: <206742.c1417674430@nixpkgs.nixlore.dev>
In-Reply-To: <206742@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#issuecomment-1417674430
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible solution is:
```
${if pkgs.lib.versionAtLeast pkgs.lib.version "23.05" then "nativeCheckInputs" else "checkInputs"} = [ thedep ];
```
(this will fail on 23.05 older than this PR, and because the version string is different on channels and on git repositories I don't think you can make it work reliably).
Another possiblity is to manually add them to nativeBuildInputs if doCheck is true.
