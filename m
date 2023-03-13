From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dc3dd: init at 7.3.0
Date: Mon, 13 Mar 2023 19:45:31 +0000
Message-ID: <220975.rc1134542389@nixpkgs.nixlore.dev>
In-Reply-To: <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
References: <220975@nixpkgs.nixlore.dev> <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220975#discussion_r1134542389
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dc3dd/default.nix b/pkgs/tools/system/dc3dd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "dc3dd";
> +  version = "7.3.0";
> +
> +  src = fetchzip {
> +    url = "mirror://sourceforge/dc3dd/dc3dd-${version}.zip";
> +    sha256 = "pYr9A9444yC0nYDOf9oDGqgzgQ5Qgtt+J4M7J35HpQg=";

SRI hashes are preferred nowadays.

```suggestion
    hash = "...";
```

if `fetchzip` has support for that. I guess it does.
