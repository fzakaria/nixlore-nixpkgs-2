From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Mon, 19 Oct 2020 21:10:40 +0000
Message-ID: <101083.rc508064398@nixpkgs.nixlore.dev>
In-Reply-To: <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508064398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -0,0 +1,34 @@
> [...]
> +# commit.
> +{ attrPath
> +, url # The git url, usually just src.url
> +}:
> +
> +let
> +  updateScript = writeScript "unstable-update-script.sh" ''
> +    #! ${stdenv.shell}

With `writeShellScript`, this line can be omitted.
