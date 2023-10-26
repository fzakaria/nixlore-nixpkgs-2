From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 00:11:43 +0000
Message-ID: <257780.r1698491552@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#pullrequestreview-1698491552
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly checking splicing as per #211340.
If attr sets are not supposed to be spliced, but their attributes are, ~~then LGTM as far as that goes~~.
EDIT: ``blender-with-packages`` may need to be revised, as it is not spliced.
https://github.com/NixOS/nixpkgs/blob/c91c46ddf11311fe334da3354edca51b7eac9ac9/pkgs/applications/misc/blender/default.nix#L30-L33
```console
nix-repl> np.__splicedPackages.blender ? __spliced                                                   
true
nix-repl> np.__splicedPackages.blender-lts ? __spliced           
true
nix-repl> np.__splicedPackages.blender-hip ? __spliced           
true
nix-repl> np.__splicedPackages.blender-hip-lts ? __spliced       
true
nix-repl> np.__splicedPackages.blender-with-packages ? __spliced                                     
false
nix-repl> np.__splicedPackages.blenderVersions ? __spliced       
false
nix-repl> np.__splicedPackages.blenderVersions.stable ? __spliced
true
nix-repl> np.__splicedPackages.blenderVersions.lts ? __spliced    
true
```
