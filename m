From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 16 Aug 2023 09:38:41 +0000
Message-ID: <248972.rc1295641300@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1295641300
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
> @@ -0,0 +1,66 @@
> [...]
> +, src
> +, meta
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "coolercontrol";
> +  inherit version src;
> +  sourceRoot = "source/coolercontrol-gui";

Sorry, something that I missed in my own code. Better to use `src`'s directory name than to assume it'll forever be `source`.

```suggestion
  sourceRoot = "${src.name}/coolercontrol-gui";
```
