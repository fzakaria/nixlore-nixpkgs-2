From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firebird: refactor
Date: Fri, 02 Sep 2022 18:46:02 +0000
Message-ID: <189495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firebird: refactor

* Firebird 2.5 is working at 2022-09-11
* Main goal of refactor was to make `firebird` package compatible with bot upgrades.
* It builds. But there are packaging issues with Firebird 3 & 4.
* I don't believe Firebird has users in nixpkgs at the moment because the package had/has been broken for a while. 
* I have disabled hydra builds for FB 2 & 3. (And no, no need to remove FB 2.5, it works. FB 3 & 4 is still not properly packaged.)

I need to update here with changes:
* Firebird 2.5 is working.
* FB 3 and 4 pending.
* Tests are pending.

* Changed downstream packages from depending on `firebird-server` to depend on `firebird-client-lib`.
  * But I need to confirm if `wt` is right. If it requires something else like `static` or `embed` then it is not allright.
    - as it is generating `libwtdbofirebird.so.4.6.1` I assume it is right.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189495
base-commit: 9974dcfc2030f9c09048278083f3a068e05b0964
