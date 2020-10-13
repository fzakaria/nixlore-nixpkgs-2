From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:43:15 +0000
Message-ID: <98093.rc504059265@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504059265
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # for some reason, zip can't decompress file that doesn't finish by .zip, but patool doesn't take this in account
> +  checkPhase = ''
> +    pytest --deselect tests/archives/test_unzip.py::TestUnzip::test_unzip \
> +      --deselect tests/archives/test_unzip.py::TestUnzip::test_unzip_file \
> +      --deselect tests/archives/test_zip.py::TestZip::test_zip \
> +      --deselect tests/archives/test_zip.py::TestZip::test_zip_file
> +  '';

Same argument as before regarding pytestCheckHook.
