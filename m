From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Mon, 24 Jun 2024 20:32:59 +0000
Message-ID: <247713.rc1651579637@nixpkgs.nixlore.dev>
In-Reply-To: <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.patch.b47308d815a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1651579637
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Customizable personal knowledge-base and blogging platform with git as backup manager";
> +    homepage = "https://github.com/tiddly-gittly/TidGi-Desktop";
> +    changelog = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/tag/v${version}";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ klchen0112 ];
> +    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
  meta = {
    changelog = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/tag/v${version}";
    description = "Customizable personal knowledge-base and blogging platform with git as backup manager";
    homepage = "https://github.com/tiddly-gittly/TidGi-Desktop";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ klchen0112 ];
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```

using `with lib;` is discouraged
