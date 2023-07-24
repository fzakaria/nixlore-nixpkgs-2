From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to declaratively install LibreOffice extensions
Date: Mon, 24 Jul 2023 10:17:18 +0000
Message-ID: <235416.c1647626455@nixpkgs.nixlore.dev>
In-Reply-To: <235416@nixpkgs.nixlore.dev>
References: <235416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235416#issuecomment-1647626455
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a request that is very similar to this so I'll place it in the same issue. I would like to have an overridable attribute called libreofficeIcons where i can pass a list of zip-archives, so I can add them as icons to libreoffice. the solution is analogous for extensions because it basically just means placing the appropriate files in the right directories at the postInstall script.

Maybe a good place to put them would actually be the wrappers though.

For what I personally want to achieve I need to place my icon-theme as zip-archive into `/usr/share/libreoffice/share/config/` which (correct me if I'm wrong translates to `$out/share/libreoffice/share/config`.

Additionally when this is achieved this could maybe be turned into a nixos-module to add an option like:
```nix
programs.libreoffice = {
    enable  = true ;
    plugins = [ ... ];
    icons = [ ... ];
}
```
