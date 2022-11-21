From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 16:42:09 +0000
Message-ID: <201562.rc1028283485@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028283485
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    sha256 = "sha256-Q6PQVnBjAjAlR725fyny+RhQFUNwxWGjLDuS5p9JKlU=";
> +  };
> +
> +  patches = [
> +    ./Remove-git-reset.patch
> +    ./Use-locale.h-instead-of-removed-xlocale.h-header.patch
> +    ./Remove-circular-definition-of-AUDIT_FILTER_EXCLUDE.patch
> +    ./Remove-system-controls-table.patch

I think this is fine for now. I'd like to see two things, if you make sense:

1. An upstream issue. I know osquery loves to pin their glibc and other dependencies, but they'll have to cut over at some point, right?
2. Some documentation, maybe in the description, about differences from upstream (namely, this one).
