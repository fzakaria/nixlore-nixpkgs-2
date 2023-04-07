From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Fri, 07 Apr 2023 13:02:16 +0000
Message-ID: <223056.rc1160686565@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1160686565
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -313,6 +313,80 @@ self: super: {
> [...]
> +      pynvim
> +      pyyaml
> +      (let
> +        version = extractDepVersion "pynvim_pp";
> +
> +        # This maps the current version of pynvim_pp to the sha256 of its source.
> +        # Hence, if the dependency version changes in the requirements.txt, the build will fail.
> +        version2Hash."456765f6dc8cef6df39ae3e61c79585258d38517" = "sha256-edDDzxR60ILFbv1CnYGxW/sJDMeRIFPjmTeiMRdvA3k=";

Basically this.

But you can pass directly to the hash parameter like

```
hash = { *commit* = "*hash*";}."${parsedCommit}"
```
