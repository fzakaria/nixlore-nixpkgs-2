From: "tomhoule" <tomhoule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: 3.2.0 -> 3.5.0
Date: Sun, 14 Aug 2022 16:54:44 +0000
Message-ID: <186684.rc945316037@nixpkgs.nixlore.dev>
In-Reply-To: <186684.patch.387f876b2d1d@nixpkgs.nixlore.dev>
References: <186684@nixpkgs.nixlore.dev> <186684.patch.387f876b2d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186684#discussion_r945316037
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -39,6 +41,12 @@ python3Packages.buildPythonApplication rec {
>      "test_copy_file_by_id"
>      "test_integration"
>      "test_get_account_info"
> +    "test_passing_api_parameters"

This one I don't think requires network, but it appears to expect some file to be there during setup, and it turns out not to be there. I haven't investigated very deeply, but I was unable to figure out if it's a hidden dependency of the test setup, something we could set up, or pointing to an actual bug in the derivation we build.
