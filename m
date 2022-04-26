From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 21:06:28 +0000
Message-ID: <161788.c1110248901@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1110248901
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @davidak can you test the installation on your laptop again?

i visited my friend again and we tested it. it works now.

now i notice many other issue that might not even be related to this change. i created them as different issues

when unfree software is disabled and the extra packages are removed, there are 2 whitespaces instead of one:

`boot.extraModulePackages = [  ];`

i have this line in `configuration.nix` without enabling auto-login. it is not needed then

```
  # Enable automatic login for the user.
  services.getty.autologinUser = "x";
```

should we really install vim, wget and firefox by default? in the default config it's commented out
