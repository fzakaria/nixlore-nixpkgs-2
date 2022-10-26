From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: clarify the meaning of the legacyPackages attribute name
Date: Wed, 26 Oct 2022 18:25:16 +0000
Message-ID: <197951.rc1006040951@nixpkgs.nixlore.dev>
In-Reply-To: <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev> <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951#discussion_r1006040951
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -45,6 +45,14 @@
> [...]
>  
> +      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
> +      # through this attribute are "legacy" packages. Instead, `legacyPackages`
> +      # is used here as a substitute for `packages` because enumerating the
> +      # entire list of packages in Nixpkgs is quite computationally expensive
> +      # due to the sheer number of packages, which in turn makes an operation
> +      # like `nix flake show nixpkgs` unusably slow. The Nix CLI recognizes this
> +      # substitute name only in Nixpkgs; it doesn't have the same meaning in

Is this true? I don't see any Nixpkgs-specific special-casing in Nix (but maybe I'm not looking hard enough).

I have a `legacyPackages` attribute in my NixOS flake, and it has the same behavior:

```
$ nix flake show
git+file:///home/vin/flake                                                             
├───colmena: unknown                                                                   
├───inputs: unknown                                                                    
├───legacyPackages                                                                     
│   └───x86_64-linux omitted (use '--legacy' to show)                                  
├───lib: unknown                                                                       
└───nixosConfigurations                                                                
    ├───bootstrap: NixOS configuration                                                 
    ├───scadrial: NixOS configuration                                                  
    └───scar: NixOS configuration                                                      

```

```
$ nix flake show nixpkgs                                                                                                                                                                                                                    
path:/nix/store/qszh53md64g0jxfb9akahgs50wsnmpiz-source?lastModified=1664281702&rev=7e52b35fe98481a279d89f9c145f8076d049d2b9                                                                                                                    
├───checks                                                                                                                                                                                                                                      
│   └───x86_64-linux                                                                                                                                                                                                                            
│       └───tarball: derivation 'nixpkgs-tarball-22.11pre20220927.7e52b35'                                                                                                                                                                      
├───htmlDocs: unknown                                                                                                                                                                                                                           
├───legacyPackages                                                                                                                                                                                                                              
│   ├───aarch64-darwin omitted (use '--legacy' to show)                                                                                                                                                                                         
│   ├───aarch64-linux omitted (use '--legacy' to show)                                                                                                                                                                                          
│   ├───armv5tel-linux omitted (use '--legacy' to show)                                                                                                                                                                                         
│   ├───armv6l-linux omitted (use '--legacy' to show)                                                                                                                                                                                           
│   ├───armv7l-linux omitted (use '--legacy' to show)                                                                                                                                                                                           
│   ├───i686-linux omitted (use '--legacy' to show)                                                                                                                                                                                             
│   ├───mipsel-linux omitted (use '--legacy' to show)                                                                                                                                                                                           
│   ├───powerpc64le-linux omitted (use '--legacy' to show)                                                                                                                                                                                      
│   ├───riscv64-linux omitted (use '--legacy' to show)                                                                                                                                                                                          
│   ├───x86_64-darwin omitted (use '--legacy' to show)                                                                                                                                                                                          
│   └───x86_64-linux omitted (use '--legacy' to show)                                                                                                                                                                                           
├───lib: unknown                                                                                                                                                                                                                                
└───nixosModules                                                                                                                                                                                                                                
    └───notDetected: NixOS module                                                                                                                                                                                                               

```
