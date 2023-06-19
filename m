From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Mon, 19 Jun 2023 18:35:08 +0000
Message-ID: <188301.c1597603954@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1597603954
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently developed a safer and easier-to-use abstraction for source filtering in a [draft PR to Nixpkgs](https://github.com/NixOS/nixpkgs/pull/222981), please take a look, try it out, and give feedback! https://discourse.nixos.org/t/easy-source-filtering-with-file-sets/29117

In particular the use case of this issue is covered with the generic `lib.fileset.fileFilter` function:

```nix
let
  fs = lib.fileset;
in
fs.fileFilter (file: file.ext == "html") ./.
```

Though we can also easily add a convenience function like `fs.fileExtFilter [ "html" ] ./.` to make this shorter :)
