From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.13 -> 1.25.0
Date: Fri, 17 Sep 2021 02:15:20 +0000
Message-ID: <138192.rc710671555@nixpkgs.nixlore.dev>
In-Reply-To: <138192.patch.3c4fe82a3d7f@nixpkgs.nixlore.dev>
References: <138192@nixpkgs.nixlore.dev> <138192.patch.3c4fe82a3d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138192#discussion_r710671555
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cloud-sql-proxy/default.nix b/pkgs/tools/misc/cloud-sql-proxy/default.nix
> @@ -1,27 +1,25 @@
> [...]
>    meta = with lib; {
>      description = "An authenticating proxy for Second Generation Google Cloud SQL databases";
> -    homepage = "https://${goPackagePath}";
> +    homepage = "https://github.com/GoogleCloudPlatform/cloudsql-proxy";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.nicknovitski ];
> +    maintainers = with maintainers; [ maintainers.nicknovitski ];
> +    platforms = platforms.linux ++ platforms.darwin;

`buildGoModule` automatically sets it to `platforms.all`
```suggestion
```
