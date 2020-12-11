From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 11 Dec 2020 19:36:16 +0000
Message-ID: <104712.rc541203288@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc541196426@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc541196426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r541203288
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
> +    lists = [ "dirbuster" "nmap" "rockyou" "seclists" "wfuzz" ];
> +  };

and then make it so that wordlists exposes a `withLists` helper similar to python's `withPackages` function:
```
  wordlists.withLists(l: with l; [ dirbuster nmap rockyou seclists wfuzz ])
```

also avoids things being "stringly" typed
