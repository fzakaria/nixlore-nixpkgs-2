From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: put findutils in nativeBuildInputs explicitly
Date: Tue, 14 Jun 2022 22:07:19 +0000
Message-ID: <177682.c1155758231@nixpkgs.nixlore.dev>
In-Reply-To: <177682@nixpkgs.nixlore.dev>
References: <177682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177682#issuecomment-1155758231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility would be for `setup.sh` to check whether or not `find` is really findutils' `find`.  ~~I'm not sure what would be the right way to perform this check.  `grep something $(find --version) || exit -1` seems too fragile.~~ Actually this is probably good enough:

```
find --version | grep -q 'GNU findutils' || (echo 'the find in $PATH is not findutils'; exit -1)
```

`setup.sh` already does this to make sure it's running under `bash` rather than some other shell.

This won't avoid problems, but it will make their root cause obvious when they arise.
