From: "RRvW" <RRvW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vaultwarden admin panel can't read server version
Date: Tue, 21 Nov 2023 20:42:15 +0000
Message-ID: <216409.c1821646819@nixpkgs.nixlore.dev>
In-Reply-To: <216409@nixpkgs.nixlore.dev>
References: <216409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216409#issuecomment-1821646819
X-GitHub-Login: RRvW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to vaultwarden getting it's version information from the  `VW_VERSION` env variable during build, which is somehow unset on Nixpkgs. It also causes the mobile clients to crash, as they depend on that information for feature detection, see https://github.com/dani-garcia/vaultwarden/discussions/3996
Should be fixed in next vaultwarden release, but as a workaround you can use overrideAttrs to inject the variable: 
```
vaultwarden.overrideAttrs (final: prev: {VW_VERSION = prev.version;  } )
```
