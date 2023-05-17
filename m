From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Wed, 17 May 2023 16:35:53 +0000
Message-ID: <223056.rc1196794141@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1196790435@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1196790435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1196794141
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -316,6 +316,81 @@ self: super: {
> [...]
> +          owner = "ms-jpq";
> +          repo = "pynvim_pp";
> +          rev = version;
> +          fetchSubmodules = false;
> +
> +          # This maps the current version of pynvim_pp to the sha256 of its source.
> +          # Hence, if the dependency version changes in the requirements.txt, the build will fail.
> +          hash = { "456765f6dc8cef6df39ae3e61c79585258d38517" = "sha256-edDDzxR60ILFbv1CnYGxW/sJDMeRIFPjmTeiMRdvA3k="; }.${version};

That was an idea by @lucasew.
Honestly I agree with you @thiagokokada, I feel like pinning the version makes sense here.
