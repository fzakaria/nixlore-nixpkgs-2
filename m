From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: path now requires conversion to a string
Date: Fri, 11 Sep 2020 04:40:21 +0000
Message-ID: <97438.c690869362@nixpkgs.nixlore.dev>
In-Reply-To: <97438@nixpkgs.nixlore.dev>
References: <97438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97438#issuecomment-690869362
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sbin` should also be part of the search path too:

````diff
@@ -11,7 +11,8 @@
   makeOpenVPNJob = cfg: name:
     let

-      path = makeBinPath (getAttr "openvpn-${name}" config.systemd.services).path;
+      packages = (getAttr "openvpn-${name}" config.systemd.services).path;
+      path = "${makeBinPath packages}:${makeSearchPathOutput "bin" "sbin" packages}";

       upScript = ''
         #! /bin/sh
````
