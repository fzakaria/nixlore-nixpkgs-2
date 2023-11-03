From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix for loading libXcursor
Date: Fri, 03 Nov 2023 10:49:21 +0000
Message-ID: <196269.c1792226218@nixpkgs.nixlore.dev>
In-Reply-To: <196269@nixpkgs.nixlore.dev>
References: <196269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196269#issuecomment-1792226218
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using 
```nix
(writeShellScriptBin "xdg-open" ''
      export LD_LIBRARY_PATH=$(echo $LD_LIBRARY_PATH | sed "s/:/\n/g"|grep -v "libXcursor"|xargs|sed "s/ /:/g")
      exec -a $0 ${mimeo}/bin/mimeo $@
    '')
 ```

 in my packages to workaround it
