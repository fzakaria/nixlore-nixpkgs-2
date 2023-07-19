From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Wed, 19 Jul 2023 19:04:44 +0000
Message-ID: <244331.c1642606144@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-1642606144
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current bisect status:
```
git bisect start
# status: waiting for both good and bad commits
# bad: [09720cc41f0dad446f119e3a6259c640d4b33003] Merge #235556: staging-next 2023-06-02
git bisect bad 09720cc41f0dad446f119e3a6259c640d4b33003
# status: waiting for good commit(s), bad commit known
# good: [a6c64b2c29b11b3a9206918a46a37a1c53cdf1a0] Merge pull request #230373 from gregod/photoprism-230506-9de9a3540
git bisect good a6c64b2c29b11b3a9206918a46a37a1c53cdf1a0
# bad: [9c289b427e36f1f317673e5456067de45f8bf2fe] Merge pull request #234994 from layus/autopatchelf-single-files
git bisect bad 9c289b427e36f1f317673e5456067de45f8bf2fe
# good: [9441fc25d1b6af4d2323549221e5eb17bb26f6bd] Merge staging-next into staging
git bisect good 9441fc25d1b6af4d2323549221e5eb17bb26f6bd
```
