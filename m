From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Mon, 01 May 2023 13:14:25 +0000
Message-ID: <212192.c1529700760@nixpkgs.nixlore.dev>
In-Reply-To: <212192@nixpkgs.nixlore.dev>
References: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192#issuecomment-1529700760
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter this error while packaging new rpm:

```mermaid
graph LR;
  rpm --> selinux
  selinux -.-> libpcre & libsepol
```

> Under normal operation the libraries in there are not available in the build environment for purity reasons.

isn't a good use case for propagatedBuildInputs ?
