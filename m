From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Mon, 19 Oct 2020 06:47:34 +0000
Message-ID: <101019.rc507509215@nixpkgs.nixlore.dev>
In-Reply-To: <101019.rc507225248@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.rc507225248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507509215
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ docutils ];
> +
> +  outputs = [ "out" "doc" "man" ];
> +
> +  RST2MAN = "rst2man";
> +
> +  configurePhase = ''
> +    ./configure

The ./configure is not supporting classical configure options, which means not overriding the configurePhase results in errors.
