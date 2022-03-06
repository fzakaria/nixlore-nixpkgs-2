From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 06 Mar 2022 16:04:27 +0000
Message-ID: <162624.rc820253895@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820253895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -101,6 +102,10 @@ py.pkgs.buildPythonApplication rec {
>      passthru = {
>        # PYTHONPATH of all dependencies used by the package
>        pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
> +
> +      tests = {
> +        netbox = nixosTests.netbox;

```suggestion
        inherit (nixosTests) netbox;
```
