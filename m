From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patool: fix the non-use of hard-coded binary
Date: Sat, 20 Nov 2021 18:26:06 +0000
Message-ID: <145130.c974691422@nixpkgs.nixlore.dev>
In-Reply-To: <145130@nixpkgs.nixlore.dev>
References: <145130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145130#issuecomment-974691422
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not normal. When running 
1. `git checkout 9012f0c8f1ff7f5c445fe3f198d4ef6992dec5fc`
2. `export PATH=result/bin`
3. `patool formats`

it is still able to locate gzip on my side :
```
gzip files:
       list: /nix/store/wdalgxw1447kfpkgcz8gisq5vm8splhy-p7zip-17.04/bin/7z 
    extract: /nix/store/wdalgxw1447kfpkgcz8gisq5vm8splhy-p7zip-17.04/bin/7z 
       test: /nix/store/wdalgxw1447kfpkgcz8gisq5vm8splhy-p7zip-17.04/bin/7z 
     create: /nix/store/wdalgxw1447kfpkgcz8gisq5vm8splhy-p7zip-17.04/bin/7z 
```

notice that `ls -lAh result` return `/nix/store/97wnngraqxbksbwgc2pl5fw1w1cav3xr-python3.9-patool-1.12` and not your `/nix/store/4hpn3lyasli5hdin3nk5a28vn6qaf2n3-python3.9-patool-1.12/bin/patool` . I'll try to rebase on master, maybe it'll help to see the error.
