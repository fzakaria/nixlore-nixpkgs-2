From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Mon, 14 Dec 2020 00:41:31 +0000
Message-ID: <90523.c744101234@nixpkgs.nixlore.dev>
In-Reply-To: <90523@nixpkgs.nixlore.dev>
References: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523#issuecomment-744101234
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to only be related to problems on the server side, not the client side. Mosh installed via system package manager on the server side does not trigger the bug. If mosh is installed via nix-env or home-manager on the server side, I am able to reproduce this. setting

```
 home.sessionVariables = {
    # see: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400657551
    LOCALE_ARCHIVE_2_11 = "/usr/bin/locale/locale-archive";
    LOCALE_ARCHIVE_2_27 = "${pkgs.glibcLocales}/lib/locale/locale-archive";
    LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
  };
```

Does not seem to help.
