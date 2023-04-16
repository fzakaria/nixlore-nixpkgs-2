From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 16 Apr 2023 15:34:58 +0000
Message-ID: <215158.rc1167965281@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1162968836@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1162968836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1167965281
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
> @@ -0,0 +1,128 @@
> [...]
> +      hour = substring 8 2 version;
> +      minute = substring 10 2 version;
> +      date = "${year}-${month}-${day}T${hour}:${minute}+0000";
> +      commitHash = fetchurl {
> +        url = "https://api.github.com/repos/${owner}/${repo}/commits/${version}";
> +        curlOpts = "--header Accept:application/vnd.github.v3.sha";
> +        hash = "sha256-jhj+bngESaWC69T/fz9rMSFIvcqn7h001QMShMDrnkc=";
> +      };

It seems from [`sqSCCSVersion.h`](https://github.com/OpenSmalltalk/opensmalltalk-vm/blob/202206021410/platforms/Cross/vm/sqSCCSVersion.h#L76-L87) that the git hash is meant to be exposed separately from the version tag, so I want to try and respect that. How about I hardcode the commit hash instead?
