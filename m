From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 21 Nov 2021 21:24:16 +0000
Message-ID: <122420.c974898378@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974898378
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen re: windows CI errors:

```
if targetos == 'linux'
  have_virtfs = (have_system and
      libattr.found() and
      libcap_ng.found())
elif targetos == 'darwin'
  have_virtfs = have_system
endif
```

looks like this is missing an `else have_virtfs = false` to handle the windows case
