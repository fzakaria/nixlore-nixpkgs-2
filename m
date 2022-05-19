From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jira-cli-go: init at 0.3.0
Date: Thu, 19 May 2022 08:39:06 +0000
Message-ID: <173440.rc876778611@nixpkgs.nixlore.dev>
In-Reply-To: <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
References: <173440@nixpkgs.nixlore.dev> <173440.patch.bb49701db87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173440#discussion_r876778611
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  checkInputs = [ less more ]; # Tests expect a pager in $PATH
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/jira version | grep ${version} > /dev/null
> +  '';

You can use the `testVersion` instead.
