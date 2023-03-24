From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Fri, 24 Mar 2023 10:04:01 +0000
Message-ID: <219826.rc1147365206@nixpkgs.nixlore.dev>
In-Reply-To: <219826.patch.4f7f469c8257@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev> <219826.patch.4f7f469c8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#discussion_r1147365206
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -12,8 +12,8 @@
>  # }
>  
>  stdenv.mkDerivation rec {
> -  pname = "timescaledb";
> -  version = "2.10.0";
> +  pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
> +  version = "2.10.1";

```suggestion
  version = "2.10.0";
```

Please undo that version bump here, as it has been merged already.
See https://github.com/NixOS/nixpkgs/pull/220264

Plus, it would require the hash further down below to change too, just like in the linked PR.
You can, however, if you'd like, rebase your PR for it, but you do not need to.
