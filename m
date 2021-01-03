From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Sun, 03 Jan 2021 12:07:30 +0000
Message-ID: <108272.rc550997219@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc550952493@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc550952493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r550997219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # There are no rust tests
> +  doCheck = false;
> +  # python tests fail with "make sure your test modules/packages have valid Python names"
> +  doInstallCheck = false;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t dist target/wheels/*.whl

This is actually part of the diff for https://github.com/NixOS/nixpkgs/pull/108271. And there is no such thing as `preInstallPhase`. I could move it to preInstall, but that would make it harder to use overrideAttrs to add a new preInstall. So I think it's good like this. It's also copied from pkgs/development/python-modules/retworkx/default.nix. If you still think this should be different, please comment on https://github.com/NixOS/nixpkgs/pull/108271.
