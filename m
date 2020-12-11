From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 11 Dec 2020 19:43:30 +0000
Message-ID: <104712.rc541210409@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r541210409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/rockyou.nix b/pkgs/tools/security/wordlists/rockyou.nix
> @@ -0,0 +1,28 @@
> [...]
> +    group = "kalilinux";
> +    owner = "packages";
> +    repo = "wordlists";
> +    rev = "debian/${version}";
> +    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
> +  } + "/rockyou.txt.gz";
> +
> +  unpackCmd = "mkdir src && gzip -dc $curSrc > src/rockyou.txt";

```suggestion
  src = fetchFromGitLab {
    group = "kalilinux";
    owner = "packages";
    repo = "wordlists";
    rev = "debian/${version}";
    sha256 = "sha256-viOd8iKLTiHrPF0azICp/F16JrPUfo4kbcGUPD2/cRs=";
  };

  unpackCmd = "mkdir src && gzip -dc ${src}/rockyou.txt.gz"> src/rockyou.txt";
```
