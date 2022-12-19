From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.13.1 -> 0.13.3
Date: Mon, 19 Dec 2022 20:20:25 +0000
Message-ID: <206905.c1358247864@nixpkgs.nixlore.dev>
In-Reply-To: <206905@nixpkgs.nixlore.dev>
References: <206905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206905#issuecomment-1358247864
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick test with sqlite was successful:
```
[nix-shell:~/.cache/nixpkgs-review/pr-206905-3]$ usql sqlite://test
Connected with driver sqlite3 (SQLite3 3.39.4)
Type "help" for help.

sq:test=> CREATE TABLE test (nya INT PRIMARY KEY);
CREATE TABLE
sq:test=> SELECT * FROM test;
(0 rows)

sq:test=> INSERT INTO test (nya) VALUES (1);
INSERT 1
sq:test=> SELECT * FROM test;
 nya 
-----
   1 
(1 row)

sq:test=>
```
