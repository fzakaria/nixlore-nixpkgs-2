From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksysguard throw message is not helpful
Date: Sat, 22 Jan 2022 19:15:22 +0000
Message-ID: <148452.c1019341670@nixpkgs.nixlore.dev>
In-Reply-To: <148452@nixpkgs.nixlore.dev>
References: <148452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148452#issuecomment-1019341670
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As **not7cd** points out in discourse, the usability issue is that it's not now possible to install everything from `plasma5Packages.plasma5` without explicitly listing the packages or turning off aliases. If the removal error should remain, is there some modification that can be made to this expression to filter out aliases? (or i guess filter out ksysguard specifically, although that still feels like a workaround)

```
 environment.systemPackages = with pkgs; 
 [] ++ builtins.filter lib.isDerivation (builtins.attrValues plasma5Packages.plasma5);
```

Does the removal message mechanism need some design tweak to better support this use case? @ttuegel @Ma27
