From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcli: init at 0.0.41
Date: Mon, 20 Mar 2023 15:48:35 +0000
Message-ID: <216043.rc1142336561@nixpkgs.nixlore.dev>
In-Reply-To: <216043.rc1141509110@nixpkgs.nixlore.dev>
References: <216043@nixpkgs.nixlore.dev> <216043.rc1141509110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216043#discussion_r1142336561
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jcli/default.nix b/pkgs/development/tools/misc/jcli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-bmPnxFvdKU5zuMsCDboSOxP5f7NnMRwS/gN0sW7eTRA=";
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/{jenkins-cli,jcli}

It can conflict with official `jenkins-cli`:
https://github.com/NixOS/nixpkgs/blob/8501a1645abcc4ad91c9eadd53061124f5bebb3b/pkgs/development/tools/continuous-integration/jenkins/default.nix#L25-L26
