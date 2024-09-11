From: "cgahr" <cgahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python's pip downloads prebuilt binaries that don't work
Date: Wed, 11 Sep 2024 09:24:09 +0000
Message-ID: <142383.c2343116860@nixpkgs.nixlore.dev>
In-Reply-To: <142383@nixpkgs.nixlore.dev>
References: <142383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142383#issuecomment-2343116860
X-GitHub-Login: cgahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatrixManAtYrService I like your idea, but on my local machine is nearly impossible to compile `ruff`.

Locking through the `pip install` docks I had another idea, however:

pip provides the following options:
```
--no-index
    Ignore package index (only looking at --find-links URLs instead).
    (environment variable: PIP_NO_INDEX)

-f, --find-links <url>
    If a URL or path to an html file, then parse for links to archives such as sdist (.tar.gz) or wheel (.whl) files. If a local path or [file://](file:///) URL that’s a directory, then look for archives in the directory listing. Links to VCS project URLs are not supported.
    (environment variable: PIP_FIND_LINKS)
```
Could we use both to point to the binary in the nix store?
