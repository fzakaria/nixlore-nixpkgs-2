From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 31 Dec 2020 22:47:33 +0000
Message-ID: <107550.rc550702085@nixpkgs.nixlore.dev>
In-Reply-To: <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev> <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#discussion_r550702085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -1,29 +1,55 @@
> [...]
> -  # harmless failure; see https://github.com/pydicom/pydicom/issues/1119
> +  checkInputs = [ pytestrunner pytestCheckHook ];
> +
> +  # Setting $HOME to prevent pytest to try to create a folder inside
> +  # /homeless-shelter which is read-only.
> +  # Linking pydicom-data dicom files to $HOME/.pydicom/data
> +  preCheck = ''
> +    export HOME=$PWD/test-home

```suggestion
    export HOME=$TMP/test-home
```
