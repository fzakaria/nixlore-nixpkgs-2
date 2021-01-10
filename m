From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Sun, 10 Jan 2021 21:13:57 +0000
Message-ID: <108978.c757545005@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757545005
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strategies used to sanity check the changes involve using a script to randomly evaluate packages, so all important packages should still evaluate.

```
nix eval --raw '(let pkgs = import ./. {}; in builtins.toJSON (builtins.attrNames pkgs))' \
   | jq -r '.[]' \
   | shuf \
    | head -n 1000 \
     | xargs -n1 nix-instantiate -A
```

Some leaf packages might have problems if they don’t follow the `callPackage` standard but pass arguments manually. Hopefully ofborg finds them.
