From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Sat, 28 Jan 2023 10:14:57 +0000
Message-ID: <206817.rc1089708267@nixpkgs.nixlore.dev>
In-Reply-To: <206817.rc1081438466@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.rc1081438466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1089708267
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      pname = "gephgui";
> +      inherit version src;
> +
> +      sourceRoot = "source/gephgui-wry/gephgui";
> +
> +      postPatch = ''
> +        rm package-lock.json
> +        ln -s ${./package-lock.json} ./package-lock.json

> I generated a lock file because fetch-npm-deps doesn't work with the upstream lock file. It seems fetch-npm-deps ignores deps without integrity.

We need to generate a correct lock file.
