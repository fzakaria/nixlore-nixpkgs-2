From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Thu, 24 Nov 2022 00:10:20 +0000
Message-ID: <202208.c1325789128@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1325789128
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm comparing the two source directories (the one in my build which has my original sha256 vs the one fetched by nix-prefetch-git), and they do hash to different values, even though they are at the same git sha:
```
pwd
/nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source
git rev-parse HEAD                                 
c53a3e153f0ab5ca933a94adc01dc6314ea8d4d1

pwd
/nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow
git rev-parse HEAD
c53a3e153f0ab5ca933a94adc01dc6314ea8d4d1
```
The only difference is some extra objects in .git:
```
diff -r /nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source /nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow                                                                                           
diff --color -r /nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source/.git/objects/info/packs /nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow/.git/objects/info/packs                                                                
1c1                                                                                                                                                                                                                                   
< P pack-646c301bd7f1112f2af8a944461ab35ba7490d2f.pack                                                                                                                                                                                
---                                                                                                                                                                                                                                   
> P pack-e83ee9d8026862ab36a3d1c708706adc3ed01e76.pack                                                                                                                                                                                
Only in /nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source/.git/objects/pack: pack-646c301bd7f1112f2af8a944461ab35ba7490d2f.idx                                                                                                       
Only in /nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source/.git/objects/pack: pack-646c301bd7f1112f2af8a944461ab35ba7490d2f.pack                                                                                                      
Only in /nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow/.git/objects/pack: pack-e83ee9d8026862ab36a3d1c708706adc3ed01e76.idx                                                                                                      
Only in /nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow/.git/objects/pack: pack-e83ee9d8026862ab36a3d1c708706adc3ed01e76.pack                                                                                                     
diff: /nix/store/xkavc7ishfgzpmfg0kmhqmwm6fnvmri8-source/provider_packages/dist: No such file or directory                                                                                                                            
diff: /nix/store/9ijxm2d0vl4jrv8yl25yw67palhf1mk6-airflow/provider_packages/dist: No such file or directory
```
I've confirmed that if the .git/objects/pack dir is the same, the sha256 from `nix hash path` then matches.

So it seems that it's fetching the same sha in both cases, but just a minor difference in the internal git state causes the computed sha of the repo to differ. Perhaps this is an artifact of `leaveDotGit` which is not often seen, since it's not used commonly? Not quite sure where to go from here, perhaps I'm missing something obvious!
