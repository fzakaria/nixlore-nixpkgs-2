From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: 3.12.1 -> 3.12.2
Date: Mon, 10 Jul 2023 13:40:59 +0000
Message-ID: <242602.rc1258285812@nixpkgs.nixlore.dev>
In-Reply-To: <242602.patch.2cc4331f0364@nixpkgs.nixlore.dev>
References: <242602@nixpkgs.nixlore.dev> <242602.patch.2cc4331f0364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242602#discussion_r1258285812
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -9,15 +9,15 @@
> [...]
> +  version = "3.12.2";
>  
>    src = fetchFromGitHub {
>      owner = "Genivia";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-kpLzv8nHye1XStHABmZHXQ2Gn+g06BFeN3u47bkKbzU=";
> +    repo = finalAttrs.pname;

overriding pname should not override the repo

```suggestion
    repo = "ugrep";
```
