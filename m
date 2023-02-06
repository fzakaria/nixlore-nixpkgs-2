From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Mon, 06 Feb 2023 04:44:31 +0000
Message-ID: <214383.c1418511306@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1418511306
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this looks like a logic error in the if else clauses.

1. `r = attach_luks2_by_tpm2_via_plugin(cd, name, flags);`
2. handle `ENXIO`
3. handle `ENOENT`
4. handle anything other than `EOPNOTSUPP`, `EAGAIN`, and no error just falls under this case
5. we cannot log something that's not an error???
