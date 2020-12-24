From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 24 Dec 2020 23:22:20 +0000
Message-ID: <107550.rc548762121@nixpkgs.nixlore.dev>
In-Reply-To: <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev> <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#discussion_r548762121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -9,21 +9,49 @@
> [...]
> +
> +  # Setting $HOME to prevent pytest to try to create a folder inside
> +  # /homeless-shelter which is read-only.
> +  # Copying pydicom-data dicom files to $HOME/.pydicom/data
> +  preCheck = ''
> +    export HOME=$PWD/test-home
> +    mkdir -p $HOME/.pydicom/data
> +    cp -r ${test_data}/data_store/data/* $HOME/.pydicom/data/

Can we use a link here?
