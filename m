From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Sun, 04 Sep 2022 12:26:34 +0000
Message-ID: <188949.rc962305474@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r962305474
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,212 @@
> [...]
> +        description = lib.mdDoc "Secret file loaded as an environment file, read <https://listmonk.app/docs/configuration/#environment-variables> for details.";
> +      };
> +    };
> +  };
> +
> +
> +  ###### implementation
> +  config = mkIf cfg.enable (mkMerge [

Feel free to completely ignore this comment because it is preference only but I prefer to avoid a large `mkMerge` like this in favour of `mkMerge` only applied to specific options as needed - as deep as possible within the option stack.
