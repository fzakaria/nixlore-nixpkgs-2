From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Sat, 29 May 2021 12:00:43 +0000
Message-ID: <124780.c850821204@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-850821204
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If should always be possible to do something like this if you need a specific ordering of keys (untested)
```nix
{
  services.unbound.settings.server = {
    include = builtins.toFile "unbound-extra.cfg" ''
      define-tag = "local";
      access-control-tag = ::1 "local";
    '';
  };
}
```
