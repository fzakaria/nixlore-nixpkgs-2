From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add PYTHONPATH
Date: Fri, 30 Jul 2021 07:26:43 +0000
Message-ID: <132012.r718788410@nixpkgs.nixlore.dev>
In-Reply-To: <132012@nixpkgs.nixlore.dev>
References: <132012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132012#pullrequestreview-718788410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the xon.sh wrapper they provide should be replaced. Calling
```
exec "python" -u -m xonsh "$@"
```
is just bad here for us. 

Instead it would be better to have
```
exec "$out/bin/xonsh" "$@"
```
xonsh is already properly wrapped so no need for manually wrapping again.
