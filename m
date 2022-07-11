From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Mon, 11 Jul 2022 13:34:12 +0000
Message-ID: <180308.c1180417208@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1180417208
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you try replacing AR with a wrapper that calls `ar "$@" && ranlib -c "$2"` as outlined in https://stackoverflow.com/a/26581710 ? This might be a meson limitation where it is lacking some support for darwin archives

Nice catch! Meson uses `ar csr` which means `ar cr` and `ranlib`, but it omits the `-c` flag.
