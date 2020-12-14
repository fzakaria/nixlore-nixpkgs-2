From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 14 Dec 2020 21:03:53 +0000
Message-ID: <104712.rc542783656@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc541196426@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc541196426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r542783656
X-GitHub-Login: Pamplemousse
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

@jonringer, I am really not familiar with this pattern...

I kinda refactored the original code (first commit); And tried to follow your hint, although I kept it separate (third commit).
Is that the kind of things you were hoping to see?

Now I am having a look on how to implement some `withLists`...
And probably have the `extraLists` feature to follow a similar idea.
