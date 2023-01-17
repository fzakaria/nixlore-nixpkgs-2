From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 12:50:43 +0000
Message-ID: <211231.rc1072169000@nixpkgs.nixlore.dev>
In-Reply-To: <211231.r1251491340@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.r1251491340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072169000
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry-plugin-up/default.nix b/pkgs/tools/package-management/poetry-plugin-up/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  format = "pyproject";
> +  nativeBuildInputs = with python.pkgs; [ poetry-core pythonRelaxDepsHook ];
> +  # break dep cycle
> +  pythonRemoveDeps = [ "poetry" ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/${version}";
```
