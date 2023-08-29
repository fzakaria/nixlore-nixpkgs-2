From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quarto for darwin
Date: Tue, 29 Aug 2023 06:44:15 +0000
Message-ID: <251957.c1696861667@nixpkgs.nixlore.dev>
In-Reply-To: <251957@nixpkgs.nixlore.dev>
References: <251957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1696861667
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can do something like:
```
src = {
    "x86_64-linux" = fetchurl {
       url = "...";
       sha256 = ...;
     };
   
     "x86_64-darwin" = fetchurl {
        ...
      };
    }.${system}
```
