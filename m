From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_hint_plan: init at 14-1.4.0
Date: Fri, 10 Jun 2022 18:13:24 +0000
Message-ID: <177192.rc894786987@nixpkgs.nixlore.dev>
In-Reply-To: <177192.patch.fdbfdc443cf9@nixpkgs.nixlore.dev>
References: <177192@nixpkgs.nixlore.dev> <177192.patch.fdbfdc443cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177192#discussion_r894786987
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pg_hint_plan";
> +  version = "14-1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossc-db";
> +    repo = pname;
> +    rev = "REL14_1_4_0";

```suggestion
    rev = "RE${builtins.replaceStrings ["-" "."] ["_" "_"] version}";
```
