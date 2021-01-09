From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Telescope fzy native
Date: Sat, 09 Jan 2021 08:29:22 +0000
Message-ID: <106592.rc554309985@nixpkgs.nixlore.dev>
In-Reply-To: <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
References: <106592@nixpkgs.nixlore.dev> <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106592#discussion_r554309985
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -579,6 +579,20 @@ self: super: {
> [...]
> +    # rm them and build our own
> +    preFixup = ''
> +      cd deps/fzy-lua-native
> +      rm -rf static/*
> +      ${gnumake}/bin/make
> +      '';
> +
> +    buildInputs = [ gcc ];

I think you can remove this line
