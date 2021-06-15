From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:57:22 +0000
Message-ID: <126531.rc651371866@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651371866
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +      description = "The Hostname under which the frontend is running.";
> +    };
> +    extraConfig = mkOption {
> +      type = types.attrs;
> +      default = {};
> +      description = "Extra config that fill directly be passed into the Vikunja config.";
> +    };
> +    config = {

I think this module would be improved by following the recommendations of https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md.

I took a few minutes to hack up your module and show what that might look like [here](https://github.com/em0lar/nixpkgs/compare/init-vikunja...aanderse:nixos/vikunja?expand=1). Please let me know if you have any questions. Unfortunately I couldn't test out my changes because this module doesn't have a NixOS test included with it. We like NixOS tests. You get bonus points if you write one :tada:
