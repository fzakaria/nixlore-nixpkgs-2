From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Tue, 25 Oct 2022 15:11:05 +0000
Message-ID: <195732.c1290725443@nixpkgs.nixlore.dev>
In-Reply-To: <195732@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#issuecomment-1290725443
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @573 could you come up with a test either in pkgs/applications/editors/vim/plugins/overrides.nix for nvim-cmp. I am using nvim-cmp on unstable (slighlty modified) without any issue (but not cmp-buffer).

@teto IDK how to do that properly, would love to contribute if I knew how.

I'm running (link above) a github action. It might be that I'm confusing the possible approaches how to set up neovim with configuration that exist...
Anyway in the gha linked above I'm trying to build the neovim provided by https://github.com/neovim/neovim/tree/master/contrib by applying https://github.com/nix-community/neovim-nightly-overlay as in: `inherit (inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}) neovim;`. I rewire the `follows` of the `neovim*` inputs to follow `staging` as well.

Also I'm taking the `vimPlugins` as of branch https://github.com/NixOS/nixpkgs/tree/staging if that is of relevance.

neovim itself I do install via home-manager as in

```nix
programs.neovim = {
      enable = true;
      package = pkgs.neovim;
      # and so on
};
```

I have a gut feeling that this is where it all goes wrong in the end, but I'm looking forward to learn about an approach that stays close to nixpkgs.
