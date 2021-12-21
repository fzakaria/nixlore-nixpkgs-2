From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra jobs should more predictably import nixpkgs so that cache hits collide with flake imports
Date: Tue, 21 Dec 2021 11:33:29 +0000
Message-ID: <151534.c998705828@nixpkgs.nixlore.dev>
In-Reply-To: <151534@nixpkgs.nixlore.dev>
References: <151534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151534#issuecomment-998705828
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misspoke for a second there.

While `revCount` is indeed recorded into `flake.lock` with a `url = "git+https://"` flake input, it seems that the system build is still lacking the proper `shortRev`...

When I build the netboot build from the release, with a full git clone, I see this:

Note, I am tracing the git-imported nixpkgs, so you can see `shortRev` is set:
```
❯ nix eval --json .#test                                                                                                                        
warning: Git tree '/home/cole/code/nixcfg' is dirty                                                                                             
trace: { checks = <CODE>; htmlDocs = <CODE>; inputs = { }; lastModified = 1639966735; lastModifiedDate = "20211220021855"; legacyPackages = <COD
E>; lib = <CODE>; narHash = "sha256-FmVGFiyqE+pjQUTCTY0H75hqrnBnbEf3VVRB4dsd4KI="; nixosModules = <CODE>; outPath = "/nix/store/pqln9fibigpl2bdf
bi7rnr4xs7gflmbl-source"; outputs = { checks = <CODE>; htmlDocs = <CODE>; legacyPackages = <CODE>; lib = <CODE>; nixosModules = <CODE>; }; rev =
 "d87b72206aadebe6722944f541f55d33fd7046fb"; revCount = 339470; shortRev = "d87b722"; sourceInfo = { lastModified = 1639966735; lastModifiedDate
 = "20211220021855"; narHash = "sha256-FmVGFiyqE+pjQUTCTY0H75hqrnBnbEf3VVRB4dsd4KI="; outPath = "/nix/store/pqln9fibigpl2bdfbi7rnr4xs7gflmbl-sou
rce"; rev = "d87b72206aadebe6722944f541f55d33fd7046fb"; revCount = 339470; shortRev = "d87b722"; submodules = false; }; submodules = false; }   
{"aarch64-linux":"/nix/store/krhlfn1j4iafv7wdqrr20p63b9gjh4li-netboot","x86_64-linux":"/nix/store/qymqb2yb9v1f7x533aidicwyg7jzbqnv-netboot"}%   
```
But then
```
❯ nix path-info -r --derivation /nix/store/krhlfn1j4iafv7wdqrr20p63b9gjh4li-netboot | grep nixos | grep pre
/nix/store/l6r97zszpnmmjkymw2a8yjh0i85i0b9h-nixos-22.05pre130979.gfedcba.drv
/nix/store/iqb5cvrbc4y6rgjnn54wkqzj3pcwynjl-nixos-system-nixos-22.05pre130979.gfedcba.drv
...
