From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: init at 5.13.0
Date: Fri, 25 Aug 2023 18:50:37 +0000
Message-ID: <246576.rc1306036180@nixpkgs.nixlore.dev>
In-Reply-To: <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
References: <246576@nixpkgs.nixlore.dev> <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246576#discussion_r1306036180
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/camunda-modeler/default.nix b/pkgs/applications/misc/camunda-modeler/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname} $out/share/applications $
> +    cp -a {locales,resources} $out/share/${pname}
> +    ln -s "${desktopItem}/share/applications/${pname}.desktop" "$out/share/applications/"

Please use `copyDesktopItems` hook by adding it to nativeBuildInputs and doing

```
  desktopItems = [
    (makeDesktopItem {
       [...]```
