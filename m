From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Tue, 15 Feb 2022 17:33:24 +0000
Message-ID: <157626.c1040569222@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1040569222
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the alternative way you suggested it seems the wrapper gets placed in $out/bin/runtimes

huh, that's odd. I cannot seem to reproduce that issue, while `_wrapDotnetProgram` shouldn't do anything platform-specific. Current code mostly looks good than, just 1 issue: it seems the `src` checksum got invalidated somehow, causing ofborg and nixpkgs-review to fail:
```
error: hash mismatch in fixed-output derivation '/nix/store/0cy94rqf0pijlfsxkhmcdvydvywql7nc-source.drv':
         specified: sha256-7odYV4FtImzX3vMUfO7sPlXkw6mOkZOFbnQLpJDXJc4=
            got:    sha256-hVtwV1MdsXaN6ZrGW4RG2HcNcv/hys/5VxGjH9vFdRE=
```

See https://github.com/NixOS/nixpkgs/pull/157626/checks?check_run_id=5151300111
