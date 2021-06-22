From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus regex substitutions have to be escaped
Date: Tue, 22 Jun 2021 14:58:00 +0000
Message-ID: <126083.c866058135@nixpkgs.nixlore.dev>
In-Reply-To: <126083@nixpkgs.nixlore.dev>
References: <126083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126083#issuecomment-866058135
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by an oversight in https://github.com/NixOS/nixpkgs/pull/97933

Passing the entire config through envsubst "steals" all of prometheus' match group references, rendering configurations using them broken.

I believe a permanent solution is to only substitute specific, named strings.

Until that can be done, I believe this warrants a revert and a backport of said revert to 21.05, since this is a very fundamental feature in Prometheus, and I don't think we should be stealing syntax, as that would require teaching users special, ad-hoc syntax-requirements beyond what's mandated by *nix* syntax requirements. :slightly_smiling_face: 

cc @WilliButz @pkern
