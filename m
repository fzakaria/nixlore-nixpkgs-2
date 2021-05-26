From: "minimal" <minimal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.839 -> 1.10.3.849
Date: Wed, 26 May 2021 16:16:39 +0000
Message-ID: <124487.c848909687@nixpkgs.nixlore.dev>
In-Reply-To: <124487@nixpkgs.nixlore.dev>
References: <124487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124487#issuecomment-848909687
X-GitHub-Login: minimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clj` has been broken since https://github.com/NixOS/nixpkgs/pull/123673 due to https://github.com/clojure/brew-install/commit/ee47d6939ca18f7eca5ce4e4d1d161b0fcb86f5a#diff-d1ce012e761120e29991dbbb23dc2b32697297c8cd238f921acb537e5e526230
```
$ clj
rlwrap: error: Cannot execute BINDIR/clojure: No such file or directory
```

Is fixed by adding this after line 36
```
 substituteInPlace clj --replace BINDIR $bin_dir
```
