From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygments: 2.13.0 -> 2.14.0
Date: Sat, 28 Jan 2023 16:03:15 +0000
Message-ID: <208594.c1407428615@nixpkgs.nixlore.dev>
In-Reply-To: <208594@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594#issuecomment-1407428615
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rich update introduces a circular dependency (for python 3.11 only):

```
rich depends on markdown-it-py
     depends on pytest-regressions (for tests)
     depends on pandas
     depends on hypothesis (for tests)
     depends on sphinx-codeautolink (for doc)
     depends on ipython
     depends on stack-data
     depends on executing
     depends on rich (for tests, python >= 3.11)
```

ref https://github.com/NixOS/nixpkgs/issues/63168
