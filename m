From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: separate assignment and export
Date: Sat, 11 Dec 2021 16:51:32 +0000
Message-ID: <150272.c991709619@nixpkgs.nixlore.dev>
In-Reply-To: <150272@nixpkgs.nixlore.dev>
References: <150272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150272#issuecomment-991709619
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The incorrect quoting causes over-evaluation problems.

```console
$ exportAppend x 'bar "baz quux"'
quux: command not found
```

Also, I don’t see any clarity advantage in replacing the normal syntax `export x+=y` with a custom function `exportAppend x y`? If this is for portability to `osh`, say that (but maybe `export x+=y` should just be added to `osh`).
