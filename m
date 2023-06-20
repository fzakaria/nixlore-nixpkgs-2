From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix credentialsFile injection
Date: Tue, 20 Jun 2023 16:59:10 +0000
Message-ID: <235388.r1488604217@nixpkgs.nixlore.dev>
In-Reply-To: <235388@nixpkgs.nixlore.dev>
References: <235388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235388#pullrequestreview-1488604217
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Using `LoadCredential=` is indeed the way to go now that it works in `ExecStartPre=`.

In another PR (or this one, should you have the energy to do it) we should also support `LoadCredentialEncrypted=`. An easy/hacky way would be to use it when `credentialsFile` is prefixed by a '<name>:' (which can be set mandatory using `systemd-creds encrypt --name "<name>"` when generating the `credentialsFile`).

Maybe something using `match` or `splitString`:
```nix
let
  splitString ":" cfg.credentialsFile
  credID = elemAt cred 0;
  credPath = elemAt cred 1;
in ...
```

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
