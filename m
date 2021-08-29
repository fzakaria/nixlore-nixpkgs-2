From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: systemctl reload transmission fails with Permissioned denied
Date: Sun, 29 Aug 2021 12:24:21 +0000
Message-ID: <135695.c907783319@nixpkgs.nixlore.dev>
In-Reply-To: <135695@nixpkgs.nixlore.dev>
References: <135695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135695#issuecomment-907783319
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcc32 the error reported by `systemd` says:
```
Changing to the requested working directory failed: Permission denied
Failed at step CHDIR spawning /nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/kill: Permission denied
```
Meaning `systemd` fails when changing the current working directory before running `kill`.
It fails even if one sets `WorkingDirectory=/` and I've bisected that to the presence of `InaccessiblePaths=/run/transmission` likely because it is hiding the `RootDirectory=/run/transmission`.
You can check that by running:
```
nsenter -a -t "$(systemctl show --property MainPID --value transmission)" findmnt
[...]
  ├─/run/transmission              tmpfs[/systemd/inaccessible/dir]  tmpfs    ro,nosuid,nodev,size=1989
[...]
```

To test the NixOS module you can copy the `transmission.nix` of you current Nixpkgs somewhere in your configuration, say `modules/services/torrent/transmission.nix`, apply [the patch](https://github.com/NixOS/nixpkgs/commit/f3ab01503509365f8edad5920f46533cc88a8907.patch) to it and add this to your configuration:
```
{
imports = [ modules/services/torrent/transmission.nix ];
disabledModules = [ "services/torrent/transmission.nix" ];
}
```
