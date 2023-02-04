From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rust-motd: init
Date: Sat, 04 Feb 2023 12:24:58 +0000
Message-ID: <188812.c1416738932@nixpkgs.nixlore.dev>
In-Reply-To: <188812@nixpkgs.nixlore.dev>
References: <188812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188812#issuecomment-1416738932
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is one of the service settings restricting filesystem access in `/var`? The following results in a permission error, even though the service is running as root.

```nix
{
  programs.rust-motd.s_s_l_certs."My domain" = "${config.security.acme.certs.my-domain.directory}/cert.pem";
}
```
