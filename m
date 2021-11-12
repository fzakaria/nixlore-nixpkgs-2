From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass-secret-service doesn't build
Date: Fri, 12 Nov 2021 13:09:47 +0000
Message-ID: <144745.c967107077@nixpkgs.nixlore.dev>
In-Reply-To: <144745@nixpkgs.nixlore.dev>
References: <144745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144745#issuecomment-967107077
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll take a look but at worst we can disable the tests
for now you can do that locally with
```
  nixpkgs.overlays = [
    (self: super: {
      pass-secret-service = super.pass-secret-service.overridePythonAttrs (oldAttrs: {
        doCheck = false;
      });
    })
  ];
```
