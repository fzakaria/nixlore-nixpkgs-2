From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Thu, 08 Jun 2023 06:28:00 +0000
Message-ID: <235918.rc1222513840@nixpkgs.nixlore.dev>
In-Reply-To: <235918.rc1216789806@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev> <235918.rc1216789806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1222513840
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-pw/default.nix b/pkgs/applications/version-management/git-pw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytest
> +    pytest-cov
> +    git
> +  ];
> +
> +  pythonImportsCheck = [ "git_pw" ];

In the past other maintainers and I have added it as additional safe-guard also for applications (usually it's covered by the unit tests already). From my point of view, adding it ensure that it's not forgotten if it's moved to `python-modules` for some reason.
