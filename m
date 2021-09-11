From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Sat, 11 Sep 2021 11:24:44 +0000
Message-ID: <120322.rc706601070@nixpkgs.nixlore.dev>
In-Reply-To: <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r706601070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -58,14 +61,29 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"
> +    wrapPythonProgramsIn "$out/share/dupeguru" "$out $propagatedBuildInputs"
> +  '';
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    black

```suggestion
```
