From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitea: keep calling the file itself evaluatable
Date: Fri, 03 Mar 2023 21:02:13 +0000
Message-ID: <219203.rc1125006535@nixpkgs.nixlore.dev>
In-Reply-To: <219203.rc1123547214@nixpkgs.nixlore.dev>
References: <219203@nixpkgs.nixlore.dev> <219203.rc1123547214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219203#discussion_r1125006535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -1,6 +1,6 @@
>  { system ? builtins.currentSystem,
>    config ? {},
> -  giteaPackage,
> +  giteaPackage ? "gitea",

Generally I don't think it's very nice to pass in a package from a different package-set, but considering that there are a bunch other tests doing the same (and >1 nixpkgs is instantiated anyways), we can save ourselves the discussion and I'll just do it :)
