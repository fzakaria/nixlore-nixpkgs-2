From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 17:48:18 +0000
Message-ID: <241458.rc1252260064@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1252260064
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -42,9 +43,36 @@
> [...]
> +      repo = old.pname;
> +      rev = "refs/tags/${old.version}";
> +      hash = "sha256-okI91Z9u5w7IHpPb9jL4Hb8+MkYJEF2qm0mqqCdyKbk=";
> +    };
> +    nativeBuildInputs = ((builtins.filter (i: i.pname != poetry-core-overlay.pname) old.nativeBuildInputs) ++ [
> +      poetry-core-overlay
> +    ]);
> +  });

I believe these overrides would be better to add to the python3 packageOverrides in the `default.nix` file:

https://github.com/NixOS/nixpkgs/pull/241458/files#diff-1e6bf80c8cd719f30a6f001e8aa296035de88b1cdb8840b953cd66b5f203a44eR8

I based this [commit](https://github.com/considerate/nixpkgs/commit/809696c8a33827dcba78d305c7449f85dc8242da) on this PR and I think it simplifies the build a bit compared to this PR.
