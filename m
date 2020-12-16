From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider 2020.3: can't open projects
Date: Wed, 16 Dec 2020 20:35:19 +0000
Message-ID: <106934.c746972040@nixpkgs.nixlore.dev>
In-Reply-To: <106934@nixpkgs.nixlore.dev>
References: <106934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106934#issuecomment-746972040
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```
nix-shell -E 'with import <nixpkgs> {}; (buildFHSUserEnv { 
  name = "rider-fhs"; 
  targetPkgs = p: [
    (p.jetbrains.rider.overrideDerivation (oldAttrs: {
      name = "rider-2020.3";
      src = fetchurl {
        url = https://download-cf.jetbrains.com/rider/JetBrains.Rider-2020.3.tar.gz;
        sha256 = "2483bea98ae598564824692cf0bf08a50a3f682cf617069737d89dcf761c1c20";
      };
    }))
  ]; 
}).env'
```
