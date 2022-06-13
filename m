From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: prometheusNoAuth flag
Date: Mon, 13 Jun 2022 00:24:18 +0000
Message-ID: <171238.c1153333294@nixpkgs.nixlore.dev>
In-Reply-To: <171238@nixpkgs.nixlore.dev>
References: <171238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171238#issuecomment-1153333294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper solution would be following https://github.com/NixOS/rfcs/pull/42 but that seems a little hard in the case of command line flags.
We could have an option `flags` that replaces all existing options and translate e.g.
```nix
flags = {
  path = "/foo/bar";
  tls = true;
};
```
to `--path "/foo/bar" --tls`.
