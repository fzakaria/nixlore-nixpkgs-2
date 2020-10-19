From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Mon, 19 Oct 2020 21:08:11 +0000
Message-ID: <101083.rc508063178@nixpkgs.nixlore.dev>
In-Reply-To: <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508063178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +  updateScript = writeScript "unstable-update-script.sh" ''
> +    #! ${stdenv.shell}
> +    set -ex
> +
> +    attr_path="$1"
> +    url="$2"

We might want to consider letting people save typing by computing the URL here from attribute path, at the cost of another evaluation. Hopefully, it will get much cheaper with evaluation cache.
