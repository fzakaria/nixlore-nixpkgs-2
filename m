From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 19:04:21 +0000
Message-ID: <104712.rc589674412@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589674412
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    group = "kalilinux";
> +    owner = "packages";
> +    repo = "wordlists";
> +    rev = "debian/${version}";
> +    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
> +  };

For congruence with the other descriptions, it might be a good idea to put `+ "rockyou.txt.gz"` after `}`:
```suggestion
  } + "rockyou.txt.gz";
```
Then, do the opposite of this change to the `gzip` unpacking line.
