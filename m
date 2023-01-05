From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 14:58:01 +0000
Message-ID: <207115.rc1062567479@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.8968bb87e2cf@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.8968bb87e2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062567479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico/default.nix b/pkgs/development/python-modules/yubico/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ pyusb ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "yubico" ];
> +
> +  checkPhase =  ''
> +    py.test -k "not usb"
> +  '';

```suggestion
  disabledTests = [
    # ...
    "usb"
  ];
```
Please fill in the comment why the test is disabled
