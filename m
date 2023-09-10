From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 10 Sep 2023 22:25:41 +0000
Message-ID: <253004.rc1320874211@nixpkgs.nixlore.dev>
In-Reply-To: <253004.r1618934244@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.r1618934244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1320874211
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/migra/default.nix b/pkgs/tools/misc/migra/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  python3,
> +  fetchPypi,
> +}: let
> +  pname = "migra";
> +  version = "3.0.1647431138";
> +in
> +  python3.pkgs.buildPythonApplication rec {
> +    inherit pname version;

Is there a reason you use the `let ... in` pattern here? You also use `rec`...

```suggestion
}:

python3.pkgs.buildPythonApplication rec {
  pname = "migra";
  version = "3.0.1647431138";
```
