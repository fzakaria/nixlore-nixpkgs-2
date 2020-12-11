From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 11 Dec 2020 23:36:02 +0000
Message-ID: <104712.rc541415659@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.4aa87f083472@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.4aa87f083472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r541415659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28894,5 +28894,9 @@ in
>  
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
> +  wordlists = callPackage ../tools/security/wordlists/default.nix {

also, you may want to change the name, it's already in use, which is why we have the 5k+ rebuilds

```
pkgs/development/libraries/cracklib/default.nix
3:, wordlists ? [ (fetchurl {
26:    ln -vs ${toString wordlists} dicts/
38:    license = licenses.lgpl21; # Different license for the wordlist: http://www.openwall.com/wordlists
```
