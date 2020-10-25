From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycmarkgfm: init at v1.0.1
Date: Sun, 25 Oct 2020 18:27:43 +0000
Message-ID: <101672.rc511631728@nixpkgs.nixlore.dev>
In-Reply-To: <101672.rc511628754@nixpkgs.nixlore.dev>
References: <101672@nixpkgs.nixlore.dev> <101672.rc511628754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101672#discussion_r511631728
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0wkbbma214f927ikn3cijxsrzkmm5cqz1x4fimrwx9s2wfphj250";
> +  };
> +
> +  propagatedBuildInputs = [ cffi ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest tests

I tried doing this, sadly this package relies on building a native extension (builds `cmark.so` as part of the setup), and it seems like `pytestCheckHook` runs in an environment where that lib is not available. It works fine with the current code. Do you have advice on how to overcome this limitation? Otherwise I'll leave this as-is. Note that [cmarkgfm](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cmarkgfm/default.nix#L17) has virtually the same build setup, and uses the `checkPhase = pytest` approach.
