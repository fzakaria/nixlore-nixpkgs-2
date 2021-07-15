From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] func: init at 3.0.3568
Date: Thu, 15 Jul 2021 20:33:04 +0000
Message-ID: <130069.rc670786066@nixpkgs.nixlore.dev>
In-Reply-To: <130069.rc669130575@nixpkgs.nixlore.dev>
References: <130069@nixpkgs.nixlore.dev> <130069.rc669130575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130069#discussion_r670786066
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" "$out/bin/func"
> +    chmod +x $out/bin/func
> +    chmod +x $out/bin/gozip
> +    find $out/bin -type f -name "*.so" -exec patchelf --set-rpath "${libPath}" {} \;
> +    wrapProgram "$out/bin/func" --prefix LD_LIBRARY_PATH : ${libPath}
> +  '';
> +  dontStrip = true;

Fails to build properly - causes patching for the rpath to break

Here is the result from calling the binary without it:
```git/nixpkgs [jc/azure-functions-core-tools●] result/bin/./func | xc
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: result/bin/./func: no version information available (required by result/bin/./func)
result/bin/./func: symbol lookup error: result/bin/./func: undefined symbol: , version
```
And here is the expected result:
```
git/nixpkgs [jc/azure-functions-core-tools●] result/bin/./func

                  %%%%%%
                 %%%%%%
            @   %%%%%%    @
          @@   %%%%%%      @@
       @@@    %%%%%%%%%%%    @@@
     @@      %%%%%%%%%%        @@
       @@         %%%%       @@
         @@      %%%       @@
           @@    %%      @@
                %%
                %


Azure Functions Core Tools
Core Tools Version:       3.0.3568 Commit hash: e30a0ede85fd498199c28ad699ab2548593f759b  (64-bit)
Function Runtime Version: 3.0.15828.0

Usage: func [context] [context] <action> [-/--options]

Contexts:
azure       Commands to log in to Azure and manage resources
durable     Commands for working with Durable Functions
extensions  Commands for installing extensions
function    Commands for creating and running functions locally
host        Commands for running the Functions host locally
kubernetes  Commands for working with Kubernetes and Azure Functions
settings    Commands for managing environment settings for the local Functions host
templates   Commands for listing available function templates
...```
