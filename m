From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: init at 1.1.0
Date: Tue, 22 Sep 2020 21:56:42 +0000
Message-ID: <96685.c697003746@nixpkgs.nixlore.dev>
In-Reply-To: <96685@nixpkgs.nixlore.dev>
References: <96685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96685#issuecomment-697003746
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When actually running this it looks for `jsHelper` inside of the bin directory - I think we need:
```nix
    postInstall = ''
      cp -r ${src}/jsHelper $out/bin/jsHelper
    '';
```
