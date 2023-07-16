From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebpf-verifier: init at 2023-07-15
Date: Sun, 16 Jul 2023 13:39:45 +0000
Message-ID: <243651.rc1264686757@nixpkgs.nixlore.dev>
In-Reply-To: <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
References: <243651@nixpkgs.nixlore.dev> <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243651#discussion_r1264686757
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -571,6 +571,8 @@ with pkgs;
>  
>    eclipse-mat = callPackage ../development/tools/eclipse-mat { };
>  
> +  ebpf-verifier = callPackage ../tools/networking/ebpf-verifier { };

```suggestion
  ebpf-verifier = callPackage ../tools/networking/ebpf-verifier { 
    # Replace this to `catch2 = catch2_3` when catch2 3.4.0 is merged
    catch2.src = fetchFromGitHub {
      owner = "catchorg";
      repo = "Catch2";
      rev = "ac93f1943762f6fc92f0dc5bac0d720a33a27530";
      hash = "sha256-2N+PJEfU3A2HY4AARR+PHiENTSlvzlJoObDARDJl15A=";
    };
  };
```

P.S.: shouldn't you use rev = [v3.4.0](https://github.com/catchorg/Catch2/releases/tag/v3.4.0) instead?

P.P.S.: oh yes, I have noticed the patch now. However, if this is compatible then there is no reason not to do this anyway...
