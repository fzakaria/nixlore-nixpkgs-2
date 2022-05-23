From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Mon, 23 May 2022 16:04:48 +0000
Message-ID: <173059.c1134863450@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#issuecomment-1134863450
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brought out an annoying bug in my code, where for some reason I set `path = [ (pkgs.copyPathToStore ./dir) ];`. Clearly it was never intended to set `path` to a list, but the old behaviour seemed to quietly transform it into a string.

Just a heads up for everybody wondering what went wrong with their setup!

```
error: cannot coerce a list to a string                
                                                                                                              
       at /nix/store/g52v4xli3y0bkfb15kvhjiqsws48kpzv-source/pkgs/build-support/trivial-builders.nix:480:39:  
                                                                                                              
          479|           mkdir -p "$(dirname ${lib.escapeShellArg x.name})"                                   
          480|           ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
             |                                       ^                                                        
          481|       '') entries}                      
(use '--show-trace' to show detailed location information)
```
