From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ombi: 4.0.1468 -> 4.3.3
Date: Sat, 15 Jan 2022 05:06:37 +0000
Message-ID: <154919.rc785272126@nixpkgs.nixlore.dev>
In-Reply-To: <154919.patch.08f437dfb731@nixpkgs.nixlore.dev>
References: <154919@nixpkgs.nixlore.dev> <154919.patch.08f437dfb731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154919#discussion_r785272126
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ombi/update.sh b/pkgs/servers/ombi/update.sh
> @@ -15,7 +15,7 @@ updateHash()
>  
>      url="https://github.com/Ombi-app/Ombi/releases/download/v$version/$os-$arch.tar.gz"
>      hash=$(nix-prefetch-url --type sha256 $url)
> -    sriHash="$(nix to-sri --type sha256 $hash)"
> +    sriHash="$(nix hash to-sri --type sha256 $hash)"

```suggestion
    sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)"
```
