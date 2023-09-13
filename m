From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Wed, 13 Sep 2023 21:26:50 +0000
Message-ID: <247773.rc1325094549@nixpkgs.nixlore.dev>
In-Reply-To: <247773.patch.35b738907488@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.patch.35b738907488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1325094549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    (
> +      local postPatchHooks=() # written to by npmConfigHook
> +      source ${npmHooks.npmConfigHook}/nix-support/setup-hook
> +      npmRoot=pagefind_web_js     npmDeps=$npmDeps_web_js     npmConfigHook
> +      npmRoot=pagefind_ui/default npmDeps=$npmDeps_ui_default npmConfigHook
> +      npmRoot=pagefind_ui/modular npmDeps=$npmDeps_ui_modular npmConfigHook
> +    )
> +  '';

_(I copied this comment from the old commit before the bump to v1.0.0)_

@winterqt Would you consider this pattern for building multiple npm projects sound, or should it be torched? I do not want to establish a bad precedent.
