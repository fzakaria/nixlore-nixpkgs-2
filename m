From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 21:16:04 +0000
Message-ID: <171577.rc892874334@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r892874334
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  postInstall = ''
> +    # use nix's nodejs instead of playwright's nodejs
> +    substituteInPlace $(find $out | grep playwright.sh) --replace '"$SCRIPT_PATH/node"' '"${nodejs}/bin/node"'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python version of the Playwright testing and automation library";
> +    homepage = "https://github.com/microsoft/playwright-python/";

Okay I have seen this trailing / so many times and it's such a nitpick but also an eye sore
```suggestion
    homepage = "https://github.com/microsoft/playwright-python";
```
