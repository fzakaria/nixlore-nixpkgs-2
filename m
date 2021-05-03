From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_1_8_5: drop
Date: Mon, 03 May 2021 12:19:29 +0000
Message-ID: <117094.r650298546@nixpkgs.nixlore.dev>
In-Reply-To: <117094@nixpkgs.nixlore.dev>
References: <117094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117094#pullrequestreview-650298546
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM minus lack of alias on dropping ``spidermonkey_1_8_5``. At the very least an explanation on why it doesn't need an alias should be added to the PR
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux
```
2 packages removed:
couchdb (†2.3.1) spidermonkey (†1.8.5)

[nix-shell:~/.cache/nixpkgs-review/pr-117094/nixpkgs]$ nix-build ./nixos/tests/couchdb.nix
...
(1.22 seconds)
couchdb3: must succeed: /nix/store/542yvgbyvm5il795axmpmns7zkgrg640-curl-jq-check-GET-_all_dbs.sh
couchdb3 #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
couchdb3 #                                  Dload  Upload   Total   Spent    Left  Speed
couchdb3 #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0[  195.395806] couchdb[532]: [notice] 2021-05-03T12:01:28.141358Z couchdb@127.0.0.1 <0.595.0> 475f48db2a 127.0.0.1:5984 127.0.0.1 testadmin GET /_all_dbs 200 ok 97
couchdb3 # 100     3    0     3    0     0     15      0 --:--:-- --:--:-- --:--:--    17
couchdb3 # 0
(1.08 seconds)
(198.90 seconds)
couchdb3 # [  195.909455] couchdb[532]: [notice] 2021-05-03T12:01:28.642327Z couchdb@127.0.0.1 <0.346.0> -------- chttpd_auth_cache changes listener died because the _users database does not exist. Create the database to silence this notice.
test script finished in 199.31s
cleaning up
killing couchdb3 (pid 7)
(0.00 seconds)
/nix/store/mmfv586g284q27mzynw8h9yj44vb2zkn-vm-test-run-couchdb
```
