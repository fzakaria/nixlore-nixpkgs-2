From: "gBasil" <gBasil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Maloja
Date: Fri, 11 Aug 2023 15:30:44 +0000
Message-ID: <162546.c1674977681@nixpkgs.nixlore.dev>
In-Reply-To: <162546@nixpkgs.nixlore.dev>
References: <162546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162546#issuecomment-1674977681
X-GitHub-Login: gBasil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt Wouldn't this throw an error? Due to the type of the option (`pkgs.formats.ini.type`), `services.maloja.settings` expects an attribute along the lines of:
```nix
services.maloja.settings.MALOJA = {
    skip_setup = true;
};
```
but you do this:
```nix
services.maloja.settings = {
    skip_setup = true;
};
```
