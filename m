From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 03 May 2021 10:39:56 +0000
Message-ID: <119942.c831177205@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-831177205
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And new timing stats: 0.18% increase.

master:

```
benchmarking nix-instantiate -A hello -A pandoc -A cassandra -A rabbitmq-server
time                 2.208 s    (2.207 s .. 2.209 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.206 s    (2.205 s .. 2.207 s)
std dev              3.017 ms   (2.088 ms .. 5.007 ms)
```

overridable with optimizations:

```
benchmarking nix-instantiate -A hello -A pandoc -A cassandra -A rabbitmq-server
time                 2.212 s    (2.211 s .. 2.213 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.211 s    (2.211 s .. 2.212 s)
std dev              2.119 ms   (1.562 ms .. 3.367 ms)
```
