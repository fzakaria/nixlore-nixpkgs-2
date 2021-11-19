From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-fcli: init at 1.0.3
Date: Fri, 19 Nov 2021 12:32:56 +0000
Message-ID: <142809.rc753154106@nixpkgs.nixlore.dev>
In-Reply-To: <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
References: <142809@nixpkgs.nixlore.dev> <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142809#discussion_r753154106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aliyun-fcli/updatedeps.sh b/pkgs/tools/admin/aliyun-fcli/updatedeps.sh
> @@ -0,0 +1,14 @@
> [...]
> +cd $GOPATH/src/github.com/aliyun
> +git clone https://github.com/aliyun/fcli
> +cd fcli
> +git checkout 996ceb142c237d7010c58e349decd7e4ed96c117
> +git apply /path/to/your/local/nixpkgs/pkgs/tools/admin/aliyun-fcli/uuiddep.patch
> +glide install
> +go mod init github.com/aliyun/fcli
> +go mod tidy

If we do go mod here the package could also use buildGoModule.
