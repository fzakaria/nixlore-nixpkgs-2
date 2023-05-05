From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Fri, 05 May 2023 11:48:21 +0000
Message-ID: <227753.rc1185999549@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1185513028@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1185513028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1185999549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +        "8.1" = "0fm9ppgx7qaggid134qnl9jkq5h97dac2ax21f1f1d0k8f5blmc2";
> +        "8.2" = "0g2yqwfrigf047dqkrvfcj318lvgp38zy522ry484mrgq7iqwvb8";
> +        "8.3" = "06mi3yr7k1a9icdljzl76xvrw6xqnvwiavgzx2g487s097mycjp4";
> +      };
> +    };
> +  }.${system} or (throw "Unsupported platform for relay: ${system}");
> +in
> +stdenv.mkDerivation {

The benefit would be that you could override `version` in the `url` without  having to replace whole URL.

There are no rules requiring it but it is a good to have in all new packages.
