From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.38.5 -> 3.39.0
Date: Sun, 03 Jul 2022 21:49:47 +0000
Message-ID: <179101.c1173177716@nixpkgs.nixlore.dev>
In-Reply-To: <179101@nixpkgs.nixlore.dev>
References: <179101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179101#issuecomment-1173177716
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7d5108c5dc6bf1f3479c0f859922ba1b09fa6dc3 broke `tracker` in `staging` and `staging-next`:

```
$ nix build -f. tracker -L
...
tracker> 24/34 tracker:data+slow / sparql                              FAIL             0.21s   killed by signal 5 SIGTRAP
...
tracker> # Tracker-DEBUG: Saving DB locale as: 'C'
tracker> Bail out! Tracker-FATAL-ERROR: --- /build/tracker-3.3.1/tests/libtracker-data/algebra/filter-scope-1.out       2022-05-31 10:51:53.000000000 +0000
tracker> +++ -  2022-07-03 21:48:38.651779946 +0000
tracker> @@ -1,12 +1,12 @@
tracker>  "1"   "1"
tracker> -"1"   "2"
tracker> -"1"   "3"
tracker>  "2"   "1"
tracker> -"2"   "2"
tracker> -"2"   "3"
tracker>  "3"   "1"
tracker> -"3"   "2"
tracker> -"3"   "3"
...
```
