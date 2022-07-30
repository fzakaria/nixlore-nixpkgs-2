From: "rsa4046" <rsa4046@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 30 Jul 2022 20:03:35 +0000
Message-ID: <178163.c1200285814@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1200285814
X-GitHub-Login: rsa4046
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have similar -- although I have no packages installed via `nix-env` (using `home-manager` in `nixos-22.05`)

```
× packagekit.service - PackageKit Daemon
     Loaded: loaded (/etc/systemd/system/packagekit.service; linked; vendor preset: enabled)
     Active: failed (Result: signal) since Sat 2022-07-30 14:43:25 CDT; 4min 45s ago
    Process: 3215 ExecStart=/nix/store/n9dma7c925x3kjcb5krvzchg1r563s4g-packagekit-1.2.5.1pre/libexec/packagekitd (code=killed, signal=ABRT)
   Main PID: 3215 (code=killed, signal=ABRT)
         IP: 0B in, 0B out
        CPU: 919ms

Jul 30 14:43:04 biggieNixOS systemd[1]: Starting PackageKit Daemon...
Jul 30 14:43:04 biggieNixOS PackageKit[3215]: daemon start
Jul 30 14:43:04 biggieNixOS systemd[1]: Started PackageKit Daemon.
Jul 30 14:43:24 biggieNixOS packagekitd[3215]: terminate called after throwing an instance of 'std::bad_variant_access'
Jul 30 14:43:24 biggieNixOS packagekitd[3215]:   what():  std::get: wrong index for variant
Jul 30 14:43:25 biggieNixOS systemd[1]: packagekit.service: Main process exited, code=killed, status=6/ABRT
Jul 30 14:43:25 biggieNixOS systemd[1]: packagekit.service: Failed with result 'signal'.

```
I don't have much to add beyond that. Restarting the `packagekit.service` daemon is _sometimes_ successful, i.e., it will continue to run.
