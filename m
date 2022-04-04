From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [NixOS 21.11] nixos/mattermost: fix evaluation with Nix >= 2.6
Date: Mon, 04 Apr 2022 21:44:38 +0000
Message-ID: <163834.c1088042411@nixpkgs.nixlore.dev>
In-Reply-To: <163834@nixpkgs.nixlore.dev>
References: <163834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163834#issuecomment-1088042411
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt I think this may have broken again because with 

```
$ nix --version
nix (Nix) 2.8.0pre20220322_d5d4d98

$ ...
building the system configuration...
error: access to canonical path '/nix/store/5f1w52jd953dvg4bs9hcwqfnlmz96ajl-mattermost-webapp-5.37.5/config/config.json' is forbidden in restricted mode

       … while realising the context of path '/nix/store/3p5hc9lxcidw93a0d9sags4qmd4l081y-mattermost-5.37.5/config/config.json'

       at /nix/store/m469hbqf0nhskgwks2s2cgly5q1cci5q-source/nixos/modules/services/web-apps/mattermost.nix:14:8:

           13|     (builtins.unsafeDiscardStringContext
           14|       (readFile "${pkgs.mattermost}/config/config.json")
             |        ^
           15|     )

       … while evaluating 'foldl''
```
