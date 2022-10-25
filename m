From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 10:13:29 +0000
Message-ID: <185756.rc1004280200@nixpkgs.nixlore.dev>
In-Reply-To: <185756.rc1004149490@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev> <185756.rc1004149490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#discussion_r1004280200
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfctl/default.nix b/pkgs/applications/networking/cluster/kfctl/default.nix
> @@ -28,5 +30,6 @@ buildGoModule rec {
>      homepage = "https://github.com/kubeflow/kfctl";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ mvnetbiz ];
> +    broken = stdenv.isDarwin; # build fails with go > 1.17

If you really want to argue about this...
```
$ ack -l badPlatform | wc -l
73
git log -G badPlatforms --oneline | wc -l
167
$ ack -l 'broken = !?is\w+' | wc -l
5
```

`badPlatforms` is better than assertions or making a package broken because it can be queried with [lib.availableOn](https://github.com/NixOS/nixpkgs/blob/a5983f7bff6981c94ff90b514a26bf2018a90c60/lib/meta.nix#L91-L99). This is used for enabling/disabling build features based on the availability of dependency.
