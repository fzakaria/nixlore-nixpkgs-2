From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Thu, 09 Feb 2023 20:53:53 +0000
Message-ID: <206598.rc1102013578@nixpkgs.nixlore.dev>
In-Reply-To: <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1102013578
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "gimme_aws_creds"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/bin/gimme-aws-creds.cmd
> +    chmod 0755 $out/bin/gimme-aws-creds

Are the permissions really not set properly by the default install phase? Sonds like a bug.
