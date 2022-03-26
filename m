From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Sat, 26 Mar 2022 11:18:02 +0000
Message-ID: <164372.rc835753193@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc832896403@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc832896403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r835753193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    go run main.go --generate-man-page > $out/${pname}.1
> +    installManPage $out/${pname}.1
> +
> +    # Currently only bash completions are provided
> +    go run main.go completion bash > $out/${pname}.bash
> +    installShellCompletion --bash --name ${pname}.bash $out/${pname}.bash

> You probably also meant rm line 22, right? Otherwise it doesn't make sense to me.

Yeah.

We don't want to create anything temporary under `$out/`. Also install shell completion like that is the nice and short way and also allows easily adding fish and zsh later.
