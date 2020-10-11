From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 20:24:45 +0000
Message-ID: <100155.c706763349@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706763349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather write:
```
if config.networking.hasFqdn then config.networking.fqdn else config.networking.hostName
```
as it reads more naturally than
```
if config.networking.fqdn == null then config.networking.hostName else config.networking.fqdn
```
in which the conditions in which the fqdn is null aren't readily apparent.

To be completely honest, I haven't had the need to use a fqdn as part of a module yet. So I'm not sure what path is the "most ergonomic".
