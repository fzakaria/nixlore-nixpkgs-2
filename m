From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minetest with PostgreSQL backend
Date: Tue, 20 Dec 2022 11:55:11 +0000
Message-ID: <206996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206996
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I try to run a Minetest server with PostgreSQL back-end, I get an error: `ERROR[Main]: /build/source/src/main.cpp:105: int main(int, char**): A fatal error occurred: Database backend postgresql not supported.`.

In https://github.com/NixOS/nixpkgs/blob/cf4a841d71e2c711e1e71af4884412250b9cd27e/pkgs/games/minetest/default.nix#L103 postgresql is correctly specified as a buildInput, but it is not used because of a missing cmake flag: `-DENABLE_POSTGRESQL=ON`.

I wrote this overlay to get through this issue:
```nix
(self: super:
{
  minetestserver = super.minetestserver.overrideAttrs (old: {
    cmakeFlags = old.cmakeFlags ++ [
      "-DENABLE_POSTGRESQL=ON"
    ];
  });
})
```
I also had to change the script in the module https://github.com/NixOS/nixpkgs/blob/8d0ca353f834f21dd4886ad31985b9bcdcc74e93/nixos/modules/services/games/minetest-server.nix#L100-L104 because it uses the minetest package, instead of the minetestserver package.
```nix
systemd.services.minetest-server.script = lib.mkForce ''
  cd /var/lib/minetest
  exec ${pkgs.minetestserver}/bin/minetestserver ${lib.concatStrings flags}
'';
```
This also probably affects other optional back-ends like leveldb but I didn't check. See https://wiki.minetest.net/Database_backends

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a Minetest world
2. edit world.mt and set the database back-end to postgres
3. start Minetest

### Expected behavior
Minetest server should also run with PostgreSQL back-end.

### Notify maintainers

@PyroLagus @fpletz @fgaz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.15.83-hardened1, NixOS, 22.11 (Raccoon), 22.11.1008.0938d73bb14`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.11.0`
- channels(root): `"nixos-22.11, nixos-unstable"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206996
