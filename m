From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless: Allow passing extraPropagatedBuildInputs
Date: Sun, 04 Sep 2022 19:47:15 +0000
Message-ID: <189769.rc962360794@nixpkgs.nixlore.dev>
In-Reply-To: <189769.patch.fae3dd386225@nixpkgs.nixlore.dev>
References: <189769@nixpkgs.nixlore.dev> <189769.patch.fae3dd386225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189769#discussion_r962360794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -12,6 +12,10 @@
>  , unpaper
>  , liberation_ttf
>  , fetchFromGitHub
> +
> +# Allow propagating additional dependencies through an override with
> +# the packages being considered in the PYTHONPATH exposed via passthru.
> +, extraPropagatedBuildInputs ? ps: []

This is a mouthful, but on on point. Could be shortend to `extraPythonPackages` or even `extraPackages`.
