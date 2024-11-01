From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtfedit: init at 1.3.3
Date: Fri, 01 Nov 2024 12:03:47 +0000
Message-ID: <258646.rc1825744745@nixpkgs.nixlore.dev>
In-Reply-To: <258646.patch.54c06b3aa66a@nixpkgs.nixlore.dev>
References: <258646@nixpkgs.nixlore.dev> <258646.patch.54c06b3aa66a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258646#discussion_r1825744745
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtfedit/package.nix b/pkgs/by-name/vt/vtfedit/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "VTF file viewer/editor";
> +    homepage = "https://nemstools.github.io/pages/VTFLib.html";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.lgpl21Plus;
> +    inherit (wine.meta) platforms;
> +    maintainers = with maintainers; [ paveloom ];

```suggestion
  meta = {
    description = "VTF file viewer/editor";
    homepage = "https://nemstools.github.io/pages/VTFLib.html";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    license = lib.licenses.lgpl21Plus;
    inherit (wine.meta) platforms;
    maintainers = with lib.maintainers; [ paveloom ];
```
