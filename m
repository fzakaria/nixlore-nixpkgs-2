From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Convert log format to fix service start
Date: Fri, 12 Aug 2022 12:59:43 +0000
Message-ID: <175558.c1213085331@nixpkgs.nixlore.dev>
In-Reply-To: <175558@nixpkgs.nixlore.dev>
References: <175558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175558#issuecomment-1213085331
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @klemensn, thanks for the patch!
I think it has unintended side-effects though, as now I don't have `config.systemd.services.{atopacct,netatop}` although `config.programs.atop.{atopacctService,netatop}.enable` are true.
I fixed it locally via
```nix
{
  systemd.services.atopacct = lib.mkIf config.programs.atop.enable
    (lib.trace "Fix: atopacct" {
      enable = true;
      wantedBy = [ "multi-user.target" ];
    });

  systemd.services.netatop =
    lib.mkIf (config.programs.atop.enable && config.programs.atop.netatop.enable)
    (lib.trace "Fix: netatop" {
      enable = true;
      wantedBy = [ "multi-user.target" ];
    });
}
```
Minimal reproducer:
```sh
nix eval --impure  --expr '((builtins.getFlake "nixpkgs").lib.nixosSystem { system = "x86_64-linux"; modules = [{ programs.atop = { enable = true; atopacctService.enable = true; }; }]; }).config.systemd.services.atopacct'
error: attribute 'atopacct' missing
```

Cheers
