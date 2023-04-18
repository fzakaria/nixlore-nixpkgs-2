From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 18 Apr 2023 14:43:26 +0000
Message-ID: <215158.rc1170147748@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1162968836@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1162968836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1170147748
X-GitHub-Login: SuperSandro2000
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

We can just fill that with dummy values to make this a lot simpler but sure if you like to manually add that.
