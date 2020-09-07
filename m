From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix paperless and other Python pkgs
Date: Mon, 07 Sep 2020 17:35:26 +0000
Message-ID: <97283.rc484531298@nixpkgs.nixlore.dev>
In-Reply-To: <97283.patch.dd7405a3085e@nixpkgs.nixlore.dev>
References: <97283@nixpkgs.nixlore.dev> <97283.patch.dd7405a3085e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97283#discussion_r484531298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/python-modules/default.nix b/pkgs/applications/office/paperless/python-modules/default.nix
> @@ -0,0 +1,34 @@
> +pyPkgs: fetchFromGitHub:
> +{
> +  django_2_0 = pyPkgs.django_2_2.overrideDerivation (_: rec {

overrideDerivation should be avoided, please use `overrideAttrs`, or in the case of python packages, `overridePythonAttrs`
