From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 01:06:51 +0000
Message-ID: <241558.rc1271619382@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271618897@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271618897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271619382
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +    "test_inline_display"
> +    "test_integration_comet"
> +
> +    # Flaky (very sensitive to dep version)
> +    "test_in_interface_as_output"
> +    "test_should_warn_url_not_having_version"
> +  ]
> +  ++ lib.optionals (!shapWorks) [

@pbsds isn't the boolean the opposite here ?
Maybe I'm understanding wrong here, but if shap works include the test, if it doesn't , then don't include it.
I added a suggestion so as to disable the test always to get rid completely of the shapworks evaluation.
