From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Mon, 12 Oct 2020 13:10:41 +0000
Message-ID: <100155.c707110765@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-707110765
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I switched from `null` to `throw`.

Just as a heads-up/disclaimer: `if config.networking.domain == null then <fallback behavior> else config.networking.fqdn` won't always be enough as the hostname can be set to an empty string in which case it will be obtained dynamically via DHCP.

Example error message:
```console
[root@friday:/var/nixpkgs]# nixos-rebuild dry-build
building the system configuration...
error: The FQDN is required but cannot be determined. Please make sure that
both networking.hostName and networking.domain are set properly.

(use '--show-trace' to show detailed location information)
```
~~Also: Apparently the `defaultText` gets escaped: `Default: "\${networking.hostName}.\${networking.domain}"` (`literalExample` might help)~~
