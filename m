From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 16 Apr 2023 15:11:52 +0000
Message-ID: <215158.rc1167961785@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1162969296@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1162969296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1167961785
X-GitHub-Login: jbaum98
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

Since they seem to do their releases with date-based tags ([`202206021410`](https://github.com/OpenSmalltalk/opensmalltalk-vm/releases/tag/202206021410)), I feel like we should have all the metadata be consistent and extract the date from the tag.
