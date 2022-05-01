From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.14.7 -> 0.15.0
Date: Sun, 01 May 2022 07:21:41 +0000
Message-ID: <171001.rc862434626@nixpkgs.nixlore.dev>
In-Reply-To: <171001.patch.2804a5019321@nixpkgs.nixlore.dev>
References: <171001@nixpkgs.nixlore.dev> <171001.patch.2804a5019321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171001#discussion_r862434626
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/test-minimal-module/default.nix b/pkgs/development/compilers/purescript/purescript/test-minimal-module/default.nix
> @@ -3,9 +3,9 @@
>  runCommand "purescript-test-minimal-module" {} ''
>    ${purescript}/bin/purs compile -o ./output ${./.}/Main.purs
>  
> -  echo 'require("./output/Main/index.js").main()' > node.js
> +  echo 'import {main} from "./output/Main/index.js"; main()' > node.mjs
>  
> -  ${nodejs}/bin/node node.js | grep "hello world" || echo "did not output hello world"
> +  ${nodejs}/bin/node node.mjs | grep "hello world" || (echo "did not output hello world"; exit 1)

Just for posterity, this was needed because of the switch from Common JS to ES modules.
