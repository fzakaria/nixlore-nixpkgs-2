From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Mon, 10 May 2021 15:36:24 +0000
Message-ID: <116690.rc629464600@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r629464600
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -48,27 +48,28 @@ let
> [...]
> -  coq-version = args.coq-version or (if version != "dev" then versions.majorMinor version else "dev");
> -  versionAtLeast = v: (coq-version == "dev") || (lib.versionAtLeast coq-version v);
> -  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
> +    { inherit release releaseRev; combined = true;
> +      location = { owner = "coq"; repo = "coq";}; }
> +    { inherit origin version; pname = "coq"; };
> +  coq-version = args.coq-version or (versions.majorMinor fetched.version);
> +  coqAtLeast = lib.versionAtLeast coq-version;

`coqAtLeast` should probably get documented as well.
