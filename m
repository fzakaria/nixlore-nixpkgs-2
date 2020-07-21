From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: csvkit package's csvsql is broken
Date: Tue, 21 Jul 2020 15:00:53 +0000
Message-ID: <93594.c661914436@nixpkgs.nixlore.dev>
In-Reply-To: <93594@nixpkgs.nixlore.dev>
References: <93594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93594#issuecomment-661914436
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be fixed with:

```
      csvkit.overridePythonAttrs (attrs: {
        propagatedBuildInputs = (attrs.propagatedBuildInputs ++ [ python3Packages.setuptools ]);
      })
```
