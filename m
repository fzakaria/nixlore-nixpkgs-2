From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Fri, 18 Dec 2020 17:58:05 +0000
Message-ID: <96368.c748232305@nixpkgs.nixlore.dev>
In-Reply-To: <96368@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#issuecomment-748232305
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ result/bin/lbry 
Starting SDK
Sandbox listening on port 5278.
Daemon: [6517] Cannot open self /nix/store/1afmqqgn95g1yp7kvwcvygxdkasla14y-lbry-0.49.1/LBRY/resources/static/daemon/lbrynet or archive /nix/store/1afmqqgn95g1yp7kvwcvygxdkasla14y-lbry-0.49.1/LBRY/resources/static/daemon/lbrynet.pkg
```
But that file exists, and you actually get the same error if you run that file on its own:
```
❯ /nix/store/1afmqqgn95g1yp7kvwcvygxdkasla14y-lbry-0.49.1/LBRY/resources/static/daemon/lbrynet 
[6689] Cannot open self /nix/store/1afmqqgn95g1yp7kvwcvygxdkasla14y-lbry-0.49.1/LBRY/resources/static/daemon/lbrynet or archive /nix/store/1afmqqgn95g1yp7kvwcvygxdkasla14y-lbry-0.49.1/LBRY/resources/static/daemon/lbrynet.pkg
```

My `result` links to that store path, lbrynet is executable by anyone, and all of its parent folders are readable and executable. I don't know if it's trying to daemonize and failing or what, but it started happening with v0.49.0.
