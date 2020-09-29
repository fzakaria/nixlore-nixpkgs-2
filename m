From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd.socket fails after some disconnections.
Date: Tue, 29 Sep 2020 23:37:41 +0000
Message-ID: <99127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99127
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

~~After some NixOS updates~~ Sometimes SSH is unreachable.

**To Reproduce**

```nix
{
	services.openssh = {
		enable = true;
		startWhenNeeded = true;
		permitRootLogin = "without-password";
		
		extraConfig = ''
			AllowGroups ssh
			MaxAuthTries 3
			LogLevel ERROR
			TCPKeepAlive no
			ClientAliveCountMax 24
			ClientAliveInterval 3600
		'';
	};
	
	systemd.services."sshd@" = {
		serviceConfig = {
			OOMScoreAdjust = "-1000";
		};
		unitConfig = {
			IgnoreOnIsolate = true;
		};
	};
}
```

**Expected behavior**

SSH always works.

**Additional context**

The logs show the following:

```
Sep 29 20:14:14 t6 systemd[1]: sshd.socket: Failed to queue service startup job (Maybe the service file is missing or not a template unit?): Transport endpoint is not connected
Sep 29 20:14:14 t6 systemd[1]: sshd.socket: Failed with result 'resources'.
Sep 29 20:14:14 t6 systemd[1]: sshd.socket: Consumed 1ms CPU time, received 216B IP traffic, sent 60B IP traffic.
```

The "Maybe the service file is missing or not a template unit?" is what led me to correlate updates.

**Notify maintainers** Unclear who these are.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(kevincox): `""`
 - channels(root): `"nixos-21.03pre244416.daaa0e33505, nixpkgs-21.03pre244458.3eb1f8a446d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
module:
- openssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99127
