From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Wed, 03 Nov 2021 16:42:14 +0000
Message-ID: <142695.rc742134833@nixpkgs.nixlore.dev>
In-Reply-To: <142695.rc735371020@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev> <142695.rc735371020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#discussion_r742134833
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ fontforge ];
> +
> +  format = "other";
> +
> +  patchPhase = ''
> +    sed -i font-patcher \
> +      -e 's,__dir__ + "/src,"'$out'/share/${pname},'

I understand your point. From my perspective, I had a different feeling while writing the code, since pname is quite long.

Do we have a coding standard, where we can define and discuss such preferences?
