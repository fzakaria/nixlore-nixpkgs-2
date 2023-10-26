From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option request: security.pam.u2f.mode and security.pam.u2f.fallback
Date: Thu, 26 Oct 2023 03:22:36 +0000
Message-ID: <245777.c1780354326@nixpkgs.nixlore.dev>
In-Reply-To: <245777@nixpkgs.nixlore.dev>
References: <245777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245777#issuecomment-1780354326
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now (experimental! read [the warning](https://github.com/NixOS/nixpkgs/blob/9d6e6e18bccb8e4dbcc5d68263cdcac16ce51973/nixos/modules/security/pam.nix#L114-L122)) options to do this, introduced in https://github.com/NixOS/nixpkgs/pull/255547. For example:

```nix
{
  security.pam.services.sudo.rules.auth.u2f.settings = {
    userpresence = 1;
    pinverification = 1;
  };
}
```

Currently, these settings must be defined individually for each service (`sudo`, `login`, etc).
