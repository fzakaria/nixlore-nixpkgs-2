From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation version from VERSION file appends a dash (-) to derivation path
Date: Wed, 04 Oct 2023 16:04:36 +0000
Message-ID: <258969.c1747213782@nixpkgs.nixlore.dev>
In-Reply-To: <258969@nixpkgs.nixlore.dev>
References: <258969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258969#issuecomment-1747213782
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible that the VERSION file contains a newline that gets replaced with a dash during sanitization?

Yes, I did not think of that, since I used `echo -n "v1.0" > VERSION` to create the file. From then I used my editor to modify and test the file.
Using `cat -A VERSION` when creating the file I get:
```console
v1.0%
```
And when just saving it in my editor (nvim) I get:
```console
v1.0$
```
So nvim in my configuration adds line feed (LF) character when saved, so it does not show as an extra line. I guess that is what gets converted to `-`.
