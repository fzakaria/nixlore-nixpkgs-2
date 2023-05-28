From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: init at 0.41.2
Date: Sun, 28 May 2023 20:22:03 +0000
Message-ID: <234634.rc1208644422@nixpkgs.nixlore.dev>
In-Reply-To: <234634.patch.3869e5358960@nixpkgs.nixlore.dev>
References: <234634@nixpkgs.nixlore.dev> <234634.patch.3869e5358960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234634#discussion_r1208644422
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/containerlab/default.nix b/pkgs/tools/networking/containerlab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-X" "github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Container-based networking lab";
> +    homepage = "https://containerlab.dev/";
> +    changelog = "https://github.com/srl-labs/containerlab/releases/tag/${src.rev}";
> +    license = licenses.bsd3;

It looks like `darwin` is only supported by a workaround leveraging a docker container.
See https://containerlab.dev/install/#mac-os and https://github.com/srl-labs/containerlab/issues/577

This should fix the ofborg CI checks :)

```suggestion
    license = licenses.bsd3;
    platforms = platforms.linux;
```
