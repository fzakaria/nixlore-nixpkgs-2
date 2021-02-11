From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: Add option to tor service for package
Date: Thu, 11 Feb 2021 20:09:58 +0000
Message-ID: <96686.c777758023@nixpkgs.nixlore.dev>
In-Reply-To: <96686@nixpkgs.nixlore.dev>
References: <96686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96686#issuecomment-777758023
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you missed one place where `pkgs.tor` is used:

```nix
    systemd.services.tor = {
      description = "Tor Daemon";
      path = [ pkgs.tor ];
```

Since everything in the systemd service definition is run from an absolute path, this probably isn't a bug as such, but I guess it does make the module depend on `pkgs.tor` even if the user has selected some other expression for the package. Is it worth making a PR to fix this?
