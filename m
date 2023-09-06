From: "dwmunster" <dwmunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx.virtualhosts.<name>.enableACME requires HTTP Listener despite DNS-based defaults
Date: Wed, 06 Sep 2023 15:52:27 +0000
Message-ID: <253651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253651
X-GitHub-Login: dwmunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Configurations will fail an assertion when no HTTP listener is available for responding to HTTP-based ACME challenges and `enableACME` is enabled on a virtual host. However, if DNS-based challenges are [configured as the default](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.md#using-dns-validation-with-web-server-virtual-hosts-module-security-acme-config-dns-with-vhosts), no such listener is required.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `services.nginx` with a `defaultListen` using `proxyProtocol = true`.
2. Configure `security.acme.defaults` with a `dnsProvider`.
3. Configure a virtual host with `enableACME = true`;

### Expected behavior
The configuration is valid and successfully deploys.

### Additional context
Assertion added in [69bb0f94](https://github.com/NixOS/nixpkgs/commit/69bb0f94dee27c8beddcf786beb89148c51e2e8c#diff-9b5561c4bb76ed61cd945467b6ccacb8343bb8ed8d2ad8a1e43505db34352722R1162).

### Notify maintainers

@RaitoBezarius
@fpletz
@ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253651
