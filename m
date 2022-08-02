From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Tue, 02 Aug 2022 12:24:14 +0000
Message-ID: <183260.rc935518223@nixpkgs.nixlore.dev>
In-Reply-To: <183260.rc935480968@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev> <183260.rc935480968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#discussion_r935518223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -1,14 +1,20 @@
> [...]
> +      "aarch64-darwin" = x86_64-darwin;
> +    }."${system}";
> +    sha256 = rec {
> +      "x86_64-linux" = "sha256-NTkb6E0GRofd63TozLPxyNZ6GxO4pAc+MWsUDKWLZDY=";
> +      "aarch64-linux" = "sha256-eB1Izvf/E0iOGkWt6fSc4oAt1sJ7XTxn/iwDNYz7WkA=";
> +      "x86_64-darwin" = "sha256-TAphdcbzbNUZpWYVaHBkhI+RsgxWmI8n8Z6VwYxHXWg=";
> +      "aarch64-darwin" = x86_64-darwin;
> +    }."${system}";

I think you want to replace ``system`` with ``stdenv.hostPlatform.system``.
