From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Mon, 10 May 2021 15:48:25 +0000
Message-ID: <116690.rc629473612@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r629473612
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -48,27 +48,28 @@ let
>    releaseRev = v: "V${v}";
>    fetched = import ../../../../build-support/coq/meta-fetch/default.nix
>      { inherit lib stdenv fetchzip; }
> -    { inherit release releaseRev; location = { owner = "coq"; repo = "coq";}; }
> -    args.version;
> -  version = fetched.version;
> -  coq-version = args.coq-version or (if version != "dev" then versions.majorMinor version else "dev");
> -  versionAtLeast = v: (coq-version == "dev") || (lib.versionAtLeast coq-version v);

@Zimmi48 this is one of the irregularities of using `dev` as the `version`
