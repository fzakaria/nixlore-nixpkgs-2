From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.3.3 -> 14.4.0
Date: Mon, 25 Oct 2021 08:40:10 +0000
Message-ID: <142833.c950671480@nixpkgs.nixlore.dev>
In-Reply-To: <142833@nixpkgs.nixlore.dev>
References: <142833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142833#issuecomment-950671480
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on my end with 
```
mak@build-worker-01:~/nixpkgs $ nix build -f . gitlab                                                               
builder for '/nix/store/6lihz2c9bi5cpr6f09q109njxx46582f-gitlab-assets-14.4.0.drv' failed with exit code 1; last 10 
log lines:                                                                                                          
  => MD5 generated in 0.280341129: 60cc453f2dfcb4b1606aea0760d33677                                                 
  Webpack assets MD5 for `master`: missing!                                                                         
  Webpack assets MD5 for `HEAD`: 60cc453f2dfcb4b1606aea0760d33677                                                   
  yarn run v1.22.15                                                                                                 
  warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry quer
ies.                                                                                                                
  $ NODE_OPTIONS="--max-old-space-size=3584" webpack --config config/webpack.config.js                              
  /bin/sh: webpack: not found                                                                                       
  error Command failed with exit code 127.                                                                          
  info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.                              
  Error: Unable to compile webpack production bundle.                                                               
cannot build derivation '/nix/store/73bw6g3k0pvf1cnd3wfywb6fx82il7yh-gitlab-14.4.0.drv': 1 dependencies couldn't be 
built                                                                                                               
[0 built (1 failed)]                                                                                                
error: build of '/nix/store/73bw6g3k0pvf1cnd3wfywb6fx82il7yh-gitlab-14.4.0.drv' failed
```

Investigating the reason for this later.
