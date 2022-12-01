From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: init at 1.0.45
Date: Thu, 01 Dec 2022 10:46:05 +0000
Message-ID: <203796.rc1036959320@nixpkgs.nixlore.dev>
In-Reply-To: <203796.patch.913ca72e58d6@nixpkgs.nixlore.dev>
References: <203796@nixpkgs.nixlore.dev> <203796.patch.913ca72e58d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203796#discussion_r1036959320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "An unofficial Microsoft Teams client";
> +    homepage = "https://github.com/IsmaelMartinez/teams-for-linux";
> +    license = licenses.gpl3;
> +    sourceProvenance = with sourceTypes; [ fromSource ];

That is wrong, we are not building from source here.

```suggestion
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
