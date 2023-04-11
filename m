From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 11 Apr 2023 15:10:21 +0000
Message-ID: <215158.rc1162969296@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1162969296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
> @@ -0,0 +1,128 @@
> [...]
> +        url = "https://api.github.com/repos/${owner}/${repo}/commits/${version}";
> +        curlOpts = "--header Accept:application/vnd.github.v3.sha";
> +        hash = "sha256-jhj+bngESaWC69T/fz9rMSFIvcqn7h001QMShMDrnkc=";
> +      };
> +      abbrevHash = substring 0 12 (builtins.readFile commitHash);
> +    in
> +    ''
> +      vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")

We can just hardcode this to 01.01.1970 like we do in many other places
