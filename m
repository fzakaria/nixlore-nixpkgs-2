From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 22 Feb 2021 07:52:11 +0000
Message-ID: <104712.rc580041638@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r580041638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  url = "mirror://sourceforge/dirbuster/DirBuster%20%28jar%20%2B%20lists%29/${version}/${pname}-${version}.zip";
> +  sha256 = "sha256-nByEKfhJ5TsZjvL4dTcgrSw0kUUPPVQNJOywdlZwiTo=";
> +
> +  postFetch = ''
> +    mkdir -p $out/share/dirbuster
> +    unzip -j $downloadedFile ${pname}-${version}/directory-list-\*.txt -d $out/share/${shared}

```suggestion
    unzip -j $downloadedFile ${name}/directory-list-\*.txt -d $out/share/${shared}
```
