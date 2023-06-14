From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: init at 2.8
Date: Wed, 14 Jun 2023 12:48:05 +0000
Message-ID: <237680.rc1229562555@nixpkgs.nixlore.dev>
In-Reply-To: <237680.patch.64ac9d57b4a3@nixpkgs.nixlore.dev>
References: <237680@nixpkgs.nixlore.dev> <237680.patch.64ac9d57b4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237680#discussion_r1229562555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "networkminer";
> +  version = "2.8";
> +
> +  src = fetchurl {
> +    # Upstream does not provide versioned releases, a mirror has been uploaded
> +    # to archive.org
> +    url = "https://archive.org/download/networkminer-${builtins.replaceStrings ["."] ["-"] version}/NetworkMiner_${builtins.replaceStrings ["."] ["-"] version}_source.zip";

```suggestion
    url = "https://archive.org/download/networkminer-${lib.replaceStrings ["."] ["-"] version}/NetworkMiner_${lib.replaceStrings ["."] ["-"] version}_source.zip";
```
