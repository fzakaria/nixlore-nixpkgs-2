From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:20:21 +0000
Message-ID: <147036.rc757457457@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757457457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha512 = "sha512-LFjGJrYJDSHT1ri2A5/p30ajLBUbT+p7puxrjQ1OxR09q0xq4qYin/4ZFxXzM8Oa8c0P2TbWRoOVNLx7ajgZnw==";
> +  };
> +
> +  postPatch = ''
> +    sed -i -e 's/0.0.0/${version}/' setup.py
> +  '';
> +
> +  pythonImportsCheck = [ "${pname}" ];

```suggestion
  pythonImportsCheck = [ "uri_template" ];
```

package has also tests we can run in addition to the above.
