From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the correct way to disable directory indexing declaratively, using the nixos options in services.wordpress or services.httpd?
Date: Sun, 19 Dec 2021 01:04:23 +0000
Message-ID: <151159.c997309008@nixpkgs.nixlore.dev>
In-Reply-To: <151159@nixpkgs.nixlore.dev>
References: <151159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151159#issuecomment-997309008
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewing the module it looks like you want something like this:
```nix
# assuming your site, example.com, is declared like so...
services.wordpress.sites."example.com" = { ... };

# you want to add this:
services.httpd.virtualHosts."example.com".extraConfig = ''
  <Directory ${config.services.httpd.virtualHosts."example.com".documentRoot}>
    Options -Indexes
  </Directory>
'';
```
Please try that and let me know how it goes.

But also keep in mind...

> P.S.: The wordpress module is really broken see #135966
