From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Sat, 11 Feb 2023 12:56:31 +0000
Message-ID: <206598.rc1103622865@nixpkgs.nixlore.dev>
In-Reply-To: <206598.rc1102013578@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.rc1102013578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1103622865
X-GitHub-Login: jbgosselin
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

Fixed permission with `chmod +x`
