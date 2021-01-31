From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Sun, 31 Jan 2021 17:34:27 +0000
Message-ID: <105896.rc567458231@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r567458231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -18,124 +19,148 @@
> [...]
>    version = "8.4p1";
>  
> +  src = if hpnSupport then
> +    fetchFromGitHub {
> +      owner = "rapier1";
> +      repo = "openssh-portable";
> +      rev =
> +        "hpn-KitchenSink-${replaceStrings [ "." "p" ] [ "_" "_P" ] version}";

```suggestion
      rev = "hpn-KitchenSink-${replaceStrings [ "." "p" ] [ "_" "_P" ] version}";
```
