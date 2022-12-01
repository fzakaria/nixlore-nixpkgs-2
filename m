From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: Remmina fails to connect RDP over TLS
Date: Thu, 01 Dec 2022 18:13:02 +0000
Message-ID: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Switching to NixOS 22.11, I cannot open a connection to a remote computer via gateway over RDP using Remmina over TLS. This must be package-specific, as I am able to do so fine (even now) with the version on NixOS 22.05.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download applicable rdp file/connection
2. Attempt to connect with Remmina

### Expected behavior
A successful opening of the RDP connection.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Only applicable log line generated, even with `G_MESSAGES_PREFIXED=all` and `G_MESSAGES_DEBUG=all` set:

```text
[12:54:36:337] [22337:23447] [ERROR][com.freerdp.core] - transport_connect_tls:freerdp_set_last_error_ex ERRCONNECT_TLS_CONNECT_FAILED [0x00020008]
```

I'm limited in what I can provide as this is work-related.

### Notify maintainers
@melsigl @ryantm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10, NixOS, 22.11 (Raccoon), 22.11.20221130.596a8e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203976
