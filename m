From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Tue, 31 Aug 2021 13:25:36 +0000
Message-ID: <124158.rc699320404@nixpkgs.nixlore.dev>
In-Reply-To: <124158.rc637955865@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.rc637955865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r699320404
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,139 @@
> [...]
> +    #     <link xlink:href="https://github.com/PixlOne/logiops/wiki/Configuration"/>
> +    #     for supported values.
> +    #   '';
> +    # };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.logiops = {

@zeorin this looks like a "bug" (intended feature which was never properly implemented?) from upstream to me:

https://github.com/PixlOne/logiops/blob/6bb470000952405b6817032c43c7215f7d070428/src/logid/CMakeLists.txt#L92-L105

If you set the value of `SYSTEMD_SERVICES_INSTALL_DIR` then upstream doesn't do install the `.service` file, which seems wrong.

I would propose that you create a PR upstream to fix this with the following commit: https://github.com/aanderse/logiops/commit/c723d0fb6bcc647ee35fe3eeb728e21ba93e1c90

I tested the above commit with this commit on top of your PR in nixpkgs and it all built as expected with the desired outcome: https://github.com/zeorin/nixpkgs/compare/feature/logiops-init...aanderse:logiops?expand=1

Let me know if you have any questions or need a hand on this.
