From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Tue, 19 Apr 2022 10:41:19 +0000
Message-ID: <169302.rc852890246@nixpkgs.nixlore.dev>
In-Reply-To: <169302.patch.8f9fd7c7757c@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.patch.8f9fd7c7757c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r852890246
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie-ntlm/default.nix b/pkgs/development/python-modules/httpie-ntlm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ httpie requests_ntlm ];
> +
> +  # Package have no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "httpie" "requests_ntlm" ];

The `pythonImportsCheck` should ensure that the module itself can be imported. 

```suggestion
  pythonImportsCheck = [ "httpie_ntlm" ];
```
