From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Wed, 17 May 2023 16:17:54 +0000
Message-ID: <223056.rc1196774799@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1196774799
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -316,6 +316,81 @@ self: super: {
> [...]
> +
> +          # This maps the current version of pynvim_pp to the sha256 of its source.
> +          # Hence, if the dependency version changes in the requirements.txt, the build will fail.
> +          hash = { "456765f6dc8cef6df39ae3e61c79585258d38517" = "sha256-edDDzxR60ILFbv1CnYGxW/sJDMeRIFPjmTeiMRdvA3k="; }.${version};
> +        };
> +        meta = with lib; {
> +          homepage = "https://github.com/ms-jpq/pynvim_pp";
> +          license = licenses.gpl3;

Either use `licenses.gpl3Only` (if this is the only supported version) or `licenses.gpl3Plus` (if any version 3+ is supported).
