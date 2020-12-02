From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mne-python: init at 0.21.2
Date: Wed, 02 Dec 2020 01:04:44 +0000
Message-ID: <105611.rc533826185@nixpkgs.nixlore.dev>
In-Reply-To: <105611.patch.05a7ac3b2afc@nixpkgs.nixlore.dev>
References: <105611@nixpkgs.nixlore.dev> <105611.patch.05a7ac3b2afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105611#discussion_r533826185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  preCheck = ''
> +    export HOME=$TMP
> +    export MNE_SKIP_TESTING_DATASET_TESTS=true
> +    export MNE_SKIP_NETWORK_TESTS=1
> +  '';
> +
> +  pythonImportsCheck = [
> +    "mne"

Does one of these packages import all other? If so it is probably not necessary to import them one by one because this should just test if some runtime dependency is missing.
