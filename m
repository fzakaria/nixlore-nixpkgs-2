From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Wed, 18 Mar 2026 20:09:11 +0000
Message-ID: <149812.c4085282825@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-4085282825
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simpler (more declarative) workaround for this (from https://github.com/NixOS/nixpkgs/issues/463016#issuecomment-3555110248) is:

```nix
environment.sessionVariables.XDG_DATA_DIRS = [ "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" ];
```
