From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Sat, 29 May 2021 11:27:52 +0000
Message-ID: <120699.c850817449@nixpkgs.nixlore.dev>
In-Reply-To: <120699@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#issuecomment-850817449
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PHP8 issue is fixed upstream, but not in a release yet: https://github.com/jvoisin/snuffleupagus/commit/3c528d9d03cec872382a6f400b5701a8fbfd59b4. Adding that commit as a patch as follows solves the issue.
```nix
patches = [
  (fetchpatch {
    url = "https://github.com/jvoisin/snuffleupagus/commit/3c528d9d03cec872382a6f400b5701a8fbfd59b4.patch";
    sha256 = "0lnj4xcl867f477mha697d1py1nwxhl18dvvg40qgflpdbywlzns";
    stripLen = 1;
  })
];
```
