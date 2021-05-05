From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Wed, 05 May 2021 10:26:03 +0000
Message-ID: <121728.c832581915@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832581915
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we generate the `private_key` automatically, e.g. using
```
${pkgs.matrix-dendrite}/bin/generate-keys --private-key matrix_key.pem.tmp ;
${pkgs.coreutils}/bin/cp -n matrix_key.pem.tmp matrix_key.pem
```
in `ExecStartPre`?
