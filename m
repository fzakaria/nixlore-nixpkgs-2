From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Sun, 04 Jun 2023 15:18:33 +0000
Message-ID: <235918.c1575607457@nixpkgs.nixlore.dev>
In-Reply-To: <235918@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#issuecomment-1575607457
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it makes sense as this is a cheap way to test even a Python
application. Here, I agree with you, I don't feel like it's a module. I am
away from laptop but I think other such examples in nixpkgs exist.

Le dim. 4 juin 2023 à 17:06, Alyssa Ross ***@***.***> a
écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/applications/version-management/git-pw/default.nix
> <https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1216789806>:
>
> > +  propagatedBuildInputs = with python3.pkgs; [
> +    pyyaml
> +    arrow
> +    click
> +    requests
> +    tabulate
> +    pbr
> +  ];
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytest
> +    pytest-cov
> +    git
> +  ];
> +
> +  pythonImportsCheck = [ "git_pw" ];
>
> Does it make sense to do an imports check for an application? If this is
> also usable as a library, then it should live in python-modules and use
> toPythonApplication in all-packages as documented in the Nixpkgs manual.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/235918#pullrequestreview-1461234648>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRFYGAC4M5Y6CUURD6DXJSQA7ANCNFSM6AAAAAAYZ435Y4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
