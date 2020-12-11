From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 11 Dec 2020 22:26:19 +0000
Message-ID: <104712.rc541363020@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc541196426@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc541196426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r541363020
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

Hmmm, I am not too sure how that would work...

Especially with the script that is currently created (to create the `wordlists` and `wordlists_path` commands).

From the example you shared, and reading more in the current `nixpkgs`, I have the impression that `cinnamon` is "just" a bundle of packages.
Right now, I was seeing `wordlists` as a 1) Bundle of wordlists, 2) Handy commands to access them.
