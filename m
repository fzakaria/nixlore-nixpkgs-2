From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aws-sam-cli, aws-sam-translator, and awscli2
Date: Mon, 20 Jun 2022 08:25:55 +0000
Message-ID: <178302.rc901390341@nixpkgs.nixlore.dev>
In-Reply-To: <178302.patch.a25847ddaa96@nixpkgs.nixlore.dev>
References: <178302@nixpkgs.nixlore.dev> <178302.patch.a25847ddaa96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178302#discussion_r901390341
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,6 +67,7 @@ with py.pkgs; buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace setup.cfg \
>        --replace "colorama>=0.2.5,<0.4.4" "colorama" \
> +      --replace "cryptography>=3.3.2,<37.0.0" "cryptography" \

not sure if this is cause of mass rebuilds, but it would be good to get this to master, as awscli2 is broken on master for now
