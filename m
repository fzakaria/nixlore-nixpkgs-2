From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] sage: aarch64 debug (please ignore)
Date: Thu, 28 Jul 2022 21:35:19 +0000
Message-ID: <183493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183493
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Sage tests are timing out 100% of the time on ofBorg aarch64. I am running some tests on this PR to find out why. The first time this happened was in June 25th (#178895, but at the time I thought it was an intermittent timeout caused by Giac). It was fine on May 27th (#175044)

Things that were tested here (in isolation) and *didn't* cause it:

*  Cython 0.29.30 (tried by backing out its update along with NumPy 1.23.1 and Pandas 1.4.3).
* Singular 4.3.1
* flint 2.9.0
* arb 2.23.0
* Python 3.10.X
* Python 3.9.13
* Using 80 testing threads (I may be misremembering, but I think it used 64 threads in the past and now it uses 80).

Something is deadlocking a bunch of threads, though, and I can't figure out what it is. ofBorg stack traces of the deadlock are [here](https://github.com/NixOS/nixpkgs/files/9226540/sage_aarch64_deadlock.txt.gz).

Update: Filed https://trac.sagemath.org/ticket/34297.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183493
base-commit: 2aecc7fdc123ae21476f17c29f8dd94a74e7ae4a
