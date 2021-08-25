From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs profile apply hangs after some unclean shutdowns.
Date: Wed, 25 Aug 2021 17:37:04 +0000
Message-ID: <135684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135684
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ipfs-pre-start hangs on `ipfs config profile apply local-discovery` on startup.

### Steps To Reproduce

```nix
	services.ipfs = {
		enable = true;
		enableGC = true;
		apiAddress = "/unix/run/ipfs-api.sock";
		gatewayAddress = "/unix/run/ipfs-gateway.sock";
		extraFlags = [
			"--enable-namesys-pubsub"
		];
		extraConfig = {
			# We don't actually want or need CORS but go-ipfs uses this to do referrer and origin checks.
			API.HTTPHeaders."Access-Control-Allow-Origin" = [
				"https://ipfs.${config.deployment.targetHost}"
			];
		};
	};
```

??? sometimes (quite often) it hangs on startup.

### Expected behavior

IPFS starts up successfully.

### Additional context

Startup can be forced via `gdb --batch --eval-command 'call exit(0)' --pid $(pgrep ipfs)`

There were no migrations that needed to be run.

### Notify maintainers

@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(kevincox): `""`
 - channels(root): `"nixos-21.05pre272380.f6b5bfdb470"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
- services.ipfs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135684
