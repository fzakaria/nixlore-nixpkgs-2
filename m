From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 22 Jan 2021 14:39:53 +0000
Message-ID: <109393.rc562675513@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc562534222@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc562534222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r562675513
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  buildCommand = ''
> +    mkdir -p $out/lib/systemd/system
> +    mkdir -p $out/packaging/nix
> +    sed -e 's|ExecStart=.*||' \

@attila-lendvai https://github.com/NixOS/nixpkgs/pull/109647/files is a recent, simple PR that uses dynamic patching. It should provide a decent starting point.
