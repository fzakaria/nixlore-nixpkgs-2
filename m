From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-ansible: 2.2.4 -> 3.0.0
Date: Wed, 26 Apr 2023 23:45:38 +0000
Message-ID: <228427.rc1178494545@nixpkgs.nixlore.dev>
In-Reply-To: <228427.patch.04635513649f@nixpkgs.nixlore.dev>
References: <228427@nixpkgs.nixlore.dev> <228427.patch.04635513649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228427#discussion_r1178494545
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -1,46 +1,46 @@
> [...]
> -  doCheck = false;
> -
> -  checkPhase = ''
> -    HOME=$TMPDIR pytest tests/
> -  '';
> +  preCheck = "export HOME=$TMPDIR";
> +  pytestFlagsArray = [ "tests/" ];
> +  disabledTests = [

Wtf they contact example.com 😲
