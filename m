From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten tries to write to /nix/store
Date: Wed, 29 Sep 2021 18:22:57 +0000
Message-ID: <139943.c930432045@nixpkgs.nixlore.dev>
In-Reply-To: <139943@nixpkgs.nixlore.dev>
References: <139943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139943#issuecomment-930432045
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @yu-re-ka for providing me with a quick-fix for this:  

```
cp -r /nix/store/ajv94air67dbyjramrjlv0y6j969hsyx-emscripten-2.0.27/share/emscripten/cache ~/.emscripten_cache
chmod u+rwX -R ~/.emscripten_cache
export EM_CACHE=~/.emscripten_cache
```  

@gebner I see how this approach is necessary to provide an experience that is satisfactory for nixos.  
However, doesn't emscripten also cache all libraries that the compiled sources link against? And if that is the case, doesn't that mean that a mutable cache location is still needed, although most common libraries are already provided by the readonly cache?  

Whatever the case, I am personally not trying to create a nixos package, but instead want to use emscripten on the command line.  
The above commands provide a way to make emscripten work on the command line by changing the cache to a mutable location.  

Could this behavior perhaps be implemented into the package so that using emscripten in private projects does not fail with cryptic error messages?
