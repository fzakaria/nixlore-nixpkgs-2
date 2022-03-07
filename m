From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haste-server: init at 3dcc43578b99dbafac35dece9d774ff2af39e8d0
Date: Mon, 07 Mar 2022 19:45:28 +0000
Message-ID: <162509.rc821046135@nixpkgs.nixlore.dev>
In-Reply-To: <162509.rc821019052@nixpkgs.nixlore.dev>
References: <162509@nixpkgs.nixlore.dev> <162509.rc821019052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162509#discussion_r821046135
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/haste.nix b/nixos/modules/services/editors/haste.nix
> @@ -0,0 +1,86 @@
> [...]
> +        rateLimits = {
> +          categories = {
> +            normal = {
> +              totalRequests = 500;
> +              every = 60000;
> +            };
> +          };
> +        };

You probably want something similar to this:

https://github.com/NixOS/nixpkgs/blob/47cd6702934434dd02bc53a67dbce3e5493e33a2/nixos/modules/services/mail/davmail.nix#L61-L81
