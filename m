From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Fri, 19 Mar 2021 22:03:26 +0000
Message-ID: <103816.rc597997166@nixpkgs.nixlore.dev>
In-Reply-To: <103816.patch.0968946551ab@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev> <103816.patch.0968946551ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#discussion_r597997166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linux kernel vendor specific hardware reset module";
> +    homepage = "https://github.com/gnif/vendor-reset";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ wedens ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    broken = kernel.kernelOlder "4.19";
```
