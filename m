From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Tue, 20 Oct 2020 20:02:10 +0000
Message-ID: <99019.c713106015@nixpkgs.nixlore.dev>
In-Reply-To: <99019@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#issuecomment-713106015
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, what if we did it like the shells: Have `pkgs.redshift.binaryPath` be `"/bin/redshift"` by setting that in a `passthru`. Then this module can just use `${cfg.package}${cfg.package.binaryPath or "/bin/redshift"}` as the executable, and we won't need an additional option, meaning this is a one-line change. The user could then make it use the gtk version with:
```nix
{
  package = pkgs.redshift // { binaryPath = "/bin/redshift-gtk"; };
}
```

How the shells do this: https://github.com/NixOS/nixpkgs/blob/37eb705a65b487046b7200dd960d549b9493cf2b/pkgs/shells/bash/5.0.nix#L124-L126 https://github.com/NixOS/nixpkgs/blob/37eb705a65b487046b7200dd960d549b9493cf2b/nixos/lib/utils.nix#L26-L29
