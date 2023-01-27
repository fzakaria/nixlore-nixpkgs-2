From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Fri, 27 Jan 2023 11:48:34 +0000
Message-ID: <210686.c1406389023@nixpkgs.nixlore.dev>
In-Reply-To: <210686@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#issuecomment-1406389023
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old interface still doesn't work for me :(
```
services.wordpress.sites."localhost" = {
  plugins = with pkgs.wordpressPackages.plugins; [
    antispam-bee
    jetpack
  ];
  themes = with pkgs.wordpressPackages.themes; [
    twentytwentytwo
  ];
};
```
I get following error
```
error: A definition for option `services.wordpress.sites.localhost.themes' is not of type `attribute set of path'. Definition values:
       - In `/home/onny/projects/nixpkgs/vm-wordpress.nix':
           [
             <derivation wordpress-theme-twentytwentytwo-1.3>
             <derivation responsive>
           ]
(use '--show-trace' to show detailed location information)
```
