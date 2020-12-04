From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox removed all my add-ons
Date: Fri, 04 Dec 2020 16:21:33 +0000
Message-ID: <105885.c738875442@nixpkgs.nixlore.dev>
In-Reply-To: <105885@nixpkgs.nixlore.dev>
References: <105885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105885#issuecomment-738875442
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly unrelated, but I haven't been able to call the home manager wrapper that configures Firefox (see below) since this merge:

```nix
  home-manager.users.mtreca.programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    profiles.mtreca = {
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.urlbar.maxRichResults" = 0;
        "browser.download.folderList" = 2;
        "browser.download.dir" = "/home/mtreca/tmp";
        "browser.urlbar.update1" = false;
      };
      userChrome = builtins.readFile ../../lib/userChrome.css;
      userContent = builtins.readFile ../../lib/userContent.css;
    };
  };
```
