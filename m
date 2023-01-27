From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Fri, 27 Jan 2023 11:51:50 +0000
Message-ID: <210686.c1406392148@nixpkgs.nixlore.dev>
In-Reply-To: <210686@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#issuecomment-1406392148
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay the warning message works now but there seems to be some type issues now

```
trace: warning: setting this option with a list is deprecated
error: attempt to call something which is not a function but a string

       at /home/onny/projects/nixpkgs/nixos/modules/services/web-apps/wordpress.nix:133:51:

          132|             (l: warn "setting this option with a list is deprecated"
          133|               listToAttrs (map (p: nameValuePair (p.name or throw "${p} does not have a name") p) l))
             |                                                   ^
          134|             (attrsOf path);
(use '--show-trace' to show detailed location information)
```
