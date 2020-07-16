From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 2.2.1 -> 2.6.1
Date: Thu, 16 Jul 2020 15:48:18 +0000
Message-ID: <93084.rc455888413@nixpkgs.nixlore.dev>
In-Reply-To: <93084.patch.565e513b1e68@nixpkgs.nixlore.dev>
References: <93084@nixpkgs.nixlore.dev> <93084.patch.565e513b1e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93084#discussion_r455888413
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
> @@ -1,15 +1,19 @@
> [...]
> -    ["aws"]="2.5.0"
> -    ["gcp"]="3.6.0"
> -    ["random"]="2.1.1"
> -    ["kubernetes"]="2.2.0"
> -    ["postgresql"]="2.1.1"
> -)
> +# bash 3 compatible for Darwin
> +plugins=(       "aws"    "gcp"    "random" "kubernetes" "postgresql");

Is there any alternative way to format plugins and versions, as these means you must count which plugin belongs to which version and it's easy to make mistake? This will be especially problematic when we will have more plugins. Maybe we can format `<plugin_name>:version`?
