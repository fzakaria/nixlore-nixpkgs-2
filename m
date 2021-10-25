From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-fcli: init at 1.0.3
Date: Mon, 25 Oct 2021 16:50:35 +0000
Message-ID: <142809.rc735785684@nixpkgs.nixlore.dev>
In-Reply-To: <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
References: <142809@nixpkgs.nixlore.dev> <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142809#discussion_r735785684
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aliyun-fcli/default.nix b/pkgs/tools/admin/aliyun-fcli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    sha256 = "sha256:1v5la0yrpqlrsfj125wh61af8gs5m03djbfjk9k9qq14hfi956vr";
> +  };
> +
> +  # see updatedeps.sh for how to generate this file
> +  goDeps = ./deps.nix;
> +
> +  patches = [./uuiddep.patch];

This patch changes the library for generating UUID's from https://github.com/satori/go.uuid to https://github.com/gofrs/uuid, a more active fork. The original library no longer compiles with this package, has not been updated since 2018, and has unpatched CVEs. This issue https://github.com/satori/go.uuid/issues/115 explains the situation.
