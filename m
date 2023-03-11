From: "jonaslanglotz" <jonaslanglotz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plausible
Date: Sat, 11 Mar 2023 10:15:55 +0000
Message-ID: <220178.c1464878430@nixpkgs.nixlore.dev>
In-Reply-To: <220178@nixpkgs.nixlore.dev>
References: <220178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220178#issuecomment-1464878430
X-GitHub-Login: jonaslanglotz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure.

```bash
cd projects
mkdir kirillrdy
cd kirillrdy
git clone git@github.com:kirillrdy/nixpkgs.git
git checkout plausible
sudo nixos-rebuild test -I nixkpgs=/home/jonaslanglotz/projects/kirillrdy/nixpkgs --fast
```

My config for plausible looks like this:

```
{config, pkgs, lib, ...}:

{
  services.plausible = {
    enable = true;

    releaseCookiePath = "/run/secrets/plausible-release-cookie";

    adminUser = {
      activate = true;
      email = "admin@localhost";
      passwordFile = "/run/secrets/plausible-admin-passwd";
    };

    server = {
      baseUrl = "http://localhost";
      port = 9010;
      secretKeybaseFile = "/run/secrets/plausible-secret-key";
    };
  };
}
```
