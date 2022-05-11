From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Wed, 11 May 2022 10:28:46 +0000
Message-ID: <169302.rc870136983@nixpkgs.nixlore.dev>
In-Reply-To: <169302.rc867828473@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.rc867828473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r870136983
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie-ntlm/default.nix b/pkgs/development/python-modules/httpie-ntlm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pythonAtLeast
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "httpie-ntlm";
> +  version = "1.0.2";
> +  format = "setuptools";
> +  disabled = pythonAtLeast "3.10";

@SuperSandro2000 thanks for follow up :-) Maybe I have misunderstood, correct me if wrong. I have now removed the disable line. So now the package can be built as long `httpie` exist for given python version and fail if not. I can see that all PR checks have passed. But `nixpkgs-review` fail for python 3.10 as expected.
