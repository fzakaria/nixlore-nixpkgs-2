From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Sun, 27 Dec 2020 01:20:33 +0000
Message-ID: <107550.rc549050200@nixpkgs.nixlore.dev>
In-Reply-To: <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev> <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#discussion_r549050200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -1,29 +1,55 @@
> [...]
> -  checkInputs = [ pytest pytestrunner pytestCheckHook ];
> -  disabledTests = [ "test_invalid_bit_depth_raises" ];
> -  # harmless failure; see https://github.com/pydicom/pydicom/issues/1119
> +  checkInputs = [ pytestrunner pytestCheckHook ];
> +
> +  # Setting $HOME to prevent pytest to try to create a folder inside
> +  # /homeless-shelter which is read-only.
> +  # Copying pydicom-data dicom files to $HOME/.pydicom/data

```suggestion
  # Linking pydicom-data dicom files to $HOME/.pydicom/data
```
