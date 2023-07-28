From: "odahoda" <odahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: logcheck
Date: Fri, 28 Jul 2023 19:42:29 +0000
Message-ID: <240383.c1656231628@nixpkgs.nixlore.dev>
In-Reply-To: <240383@nixpkgs.nixlore.dev>
References: <240383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240383#issuecomment-1656231628
X-GitHub-Login: odahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the script to build the default rules gets confused by the `${pkgs.logcheck}/etc/logcheck/logcheck.logfiles.d` directory (introduced by logcheck 1.4.1).

Possible workaround:
```
    nixpkgs.overlays = [(self: super: {
      logcheck = super.logcheck.overrideAttrs (old: {
        postInstall = "rm -r $out/etc/logcheck/logcheck.logfiles.d";
      });
    })];
```
