From: "turlando" <turlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: slskd
Date: Sun, 02 Apr 2023 15:00:47 +0000
Message-ID: <220774.c1493366061@nixpkgs.nixlore.dev>
In-Reply-To: <220774@nixpkgs.nixlore.dev>
References: <220774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220774#issuecomment-1493366061
X-GitHub-Login: turlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to package slskd. It's far from done, and it would be my first contribution to nixpkgs, so it's taking more than it should.

[This is what I've done so far](https://gist.github.com/turlando/9604cb242cc49161143e39f2f7a893e8). This is coming from my local nix host configuration. I don't think I have more time for today. I will try to integrate that into nixpkgs and write a nixos module as well in the future.

Right now I'm stuck at building the frontend. Running `% nix-build -E "with import <nixpkgs> {}; callPackage ./web.nix {}"` I get
```
npm WARN ERESOLVE overriding peer dependency                       
npm WARN While resolving: craco-less@2.0.0
npm WARN Found: @craco/craco@7.0.0                                                                                                                                           
npm WARN node_modules/@craco/craco                                                    
npm WARN   dev @craco/craco@"^7.0.0" from the root project
npm WARN   1 more (@semantic-ui-react/craco-less)                                                                                                                            
npm WARN                                                                                                                                                                     
npm WARN Could not resolve dependency:                                                                                                                                       
npm WARN peer @craco/craco@"^7.0.0" from @semantic-ui-react/craco-less@3.0.0                                                                                                 
npm WARN node_modules/@semantic-ui-react/craco-less
npm WARN   dev @semantic-ui-react/craco-less@"^3.0.0" from the root project
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: craco-less@2.0.0
npm WARN Found: peer @craco/craco@"^6.0.0" from the root project
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer @craco/craco@"^6.0.0" from the root project
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/@craco%2fcraco failed: cache mode is 'only-if-cached' but no cached response is available.
```
I think it's due to #223964, but I don't have more time now to dig further. Any help would be appreciated.
