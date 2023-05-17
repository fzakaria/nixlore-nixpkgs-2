From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Wed, 17 May 2023 16:32:23 +0000
Message-ID: <223056.rc1196790435@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1196790435
X-GitHub-Login: thiagokokada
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

I am not really sure how I feel about this. This looks much more complicated than it should, and also will unnecessary break almost every time someone upgrades the Vim plugins.

If you want to keep the code in a way to ensure that the code will break after updates, I would suggest something simpler, like:

```nix
assert version == "456765f6dc8cef6df39ae3e61c79585258d38517";
```

Inside the `let in` above. Then the `src` part becomes just:

```nix
src = fetchFromGitHub {
  owner = "ms-jpq";
  repo = "pynvim_pp";
  rev = version;
  fetchSubmodules = false;
  hash = "sha256-edDDzxR60ILFbv1CnYGxW/sJDMeRIFPjmTeiMRdvA3k=";
}
```

However, maybe I would just set the known rev/hash that is today, and in case of upgrades we can just let it upgrade until something breaks visibly and someone is interested in upgrading it. Because it is not like every upgrade is breaking, but having your configuration broken because someone else bumped something completely unrelated (another vim plugin) is annoying.

Your choice since you're the maintainer.
