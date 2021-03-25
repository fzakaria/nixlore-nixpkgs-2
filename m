From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Thu, 25 Mar 2021 00:18:24 +0000
Message-ID: <116107.rc600957944@nixpkgs.nixlore.dev>
In-Reply-To: <116107.rc600947307@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.rc600947307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r600957944
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -26,19 +26,46 @@ in {
> [...]
>        '';
>      };
>  
>      journalFile = mkOption {
> -      type = types.path;
> -      example = "/home/hledger/.hledger.journal";
> +      type = types.str;
> +      default = ".hledger.journal";

I guess that would make sense to have. I implemented an assertion:

```
error:                                                                                                                               
       Failed assertions:                                                                                                            
       - services.hledger-web.journalFile is no longer defined as a path, but                                                        
       as a file name located in services.hledger-web.stateDir.                                                                      
```

Given that `hledger` wasn't mentioned once in the NixOS release notes, I'd figure the module isn't used enough to justify an entry?
