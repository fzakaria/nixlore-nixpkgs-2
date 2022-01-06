From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x2goserver does not function: missing dependency?
Date: Thu, 06 Jan 2022 21:20:19 +0000
Message-ID: <104266.c1006942961@nixpkgs.nixlore.dev>
In-Reply-To: <104266@nixpkgs.nixlore.dev>
References: <104266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104266#issuecomment-1006942961
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you have to use the module so that the wrapper in /run/wrappers/bin/ is created

the package expr has
```
      substituteInPlace X2Go/Server/DB.pm \
        --replace '$x2go_lib_path/libx2go-server-db-sqlite3-wrapper' \
                  '/run/wrappers/bin/x2gosqliteWrapper'
```
