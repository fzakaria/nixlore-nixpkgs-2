From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.matplotlib: Can't find a usable tk.tcl
Date: Tue, 30 May 2023 12:24:00 +0000
Message-ID: <234962.c1568341844@nixpkgs.nixlore.dev>
In-Reply-To: <234962@nixpkgs.nixlore.dev>
References: <234962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234962#issuecomment-1568341844
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the `TK_LIBRARY` var to the env using `shellHook` of `mkShell` seems to fix it. 
```
shellHook = ''
    export TK_LIBRARY="${pkgs.tk}/lib/${pkgs.tk.libPrefix}"
'';
```
But why is it needed?
