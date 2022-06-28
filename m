From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Tue, 28 Jun 2022 07:41:56 +0000
Message-ID: <179159.rc908146056@nixpkgs.nixlore.dev>
In-Reply-To: <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r908146056
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
> @@ -35,8 +35,7 @@ buildPythonPackage rec {
>      trio
>      trio-websocket
>      urllib3
> -  ] ++ urllib3.optional-dependencies.secure

`selenium` wants [`secure` and `socks`](https://github.com/SeleniumHQ/selenium/blob/trunk/py/setup.py#L67). Would help in the future if it's commented why `urllib3.optional-dependencies.secure` should not be added.
