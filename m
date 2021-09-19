From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support setting defaults for security.acme.certs
Date: Sun, 19 Sep 2021 00:27:50 +0000
Message-ID: <138478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138478
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The ACME support in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix is nicely integrated with other modules; for example, services.httpd will automatically configure security.acme.certs based on the other configuration in services.httpd: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/web-servers/apache-httpd/default.nix#L672

However, if there's anything nonstandard about how certificates need to be acquired (for example, if one is using DNS-based authentication and needs to set security.acme.certs.<domain>.{dnsProvider,credentialsFile}), this integration won't work and one is forced to do things more manually.

If we supported configuring defaults at the security.acme level (e.g. security.acme.{dnsProvider,credentialsFile}) the user could customize the process of acquiring certificates, while still getting automated integration with other services.

I'm not sure exactly what form this should take, hence why I'm filing this issue instead of just doing it and submitting a PR, but happy to do it if someone can give me a few pointers to other services that have this kind of defaulting structure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138478
