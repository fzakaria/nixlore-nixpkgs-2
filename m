From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprotobuf-mutator: init at 1.0
Date: Tue, 03 Aug 2021 22:07:22 +0000
Message-ID: <132488.rc682134031@nixpkgs.nixlore.dev>
In-Reply-To: <132488.rc682097861@nixpkgs.nixlore.dev>
References: <132488@nixpkgs.nixlore.dev> <132488.rc682097861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132488#discussion_r682134031
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprotobuf-mutator/default.nix b/pkgs/development/libraries/libprotobuf-mutator/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sha256 = "sha256-E4EL0c/v1IAZ7nDQQFRflls5BG5juUfq0ztTBuAGDXk=";
> +  };
> +
> +  patches = [ ./local_googletest.patch ];
> +
> +  postPatch = ''
> +    # Remove examples as they require to pull external repositories.
> +    rm -R examples/

if you ripgrep nixpkgs... (quick and dirty and not too accurate)

 ```
rg "rm " | grep "\-r" | wc -l 
1098

rg "rm " | grep "\-R" | wc -l
38

```

so many be -r wins by frequency.... i never actually new you could do -R , i'm sure on other unixes thats not even an option!!!
