From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle path to nixpkgs with spaces
Date: Sat, 09 Oct 2021 23:26:47 +0000
Message-ID: <141121.c939375615@nixpkgs.nixlore.dev>
In-Reply-To: <141121@nixpkgs.nixlore.dev>
References: <141121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141121#issuecomment-939375615
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change still wouldn't make paths with spaces work
There are two instances of
```sh
mkdir -p $(dirname "$OUT/$mf")
```
they needs to be changed to
```sh
mkdir -p "$(dirname "$OUT/$mf")"
```
to avoid splitting
