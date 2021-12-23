From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: compiled executables are broken on Mac
Date: Thu, 23 Dec 2021 17:42:05 +0000
Message-ID: <151223.c1000445277@nixpkgs.nixlore.dev>
In-Reply-To: <151223@nixpkgs.nixlore.dev>
References: <151223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151223#issuecomment-1000445277
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not sure what's wrong. Seems fine when I test it with both `bash` and `zsh`, at least with linux:

```
zsh$ 
zsh$ echo $DYLD_LIBRARY_PATH

zsh$ export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH${DYLD_LIBRARY_PATH:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib'
zsh$ echo $DYLD_LIBRARY_PATH                                                                                                                        
/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib
zsh$ export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH${DYLD_LIBRARY_PATH:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib'
zsh$ echo $DYLD_LIBRARY_PATH                                                                                                                        
/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib:/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib
zsh$ 

```

The newly added tests in #151237 also seem to work fine on darwin.

Can you provide the output of `idris2 --paths` and also `cat` your idris2 wrapper script:

```
cat $(which idris2)
```
