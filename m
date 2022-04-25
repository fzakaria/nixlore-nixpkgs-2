From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> unstable-2022-04-20
Date: Mon, 25 Apr 2022 15:38:24 +0000
Message-ID: <169347.rc857767447@nixpkgs.nixlore.dev>
In-Reply-To: <169347.rc856275494@nixpkgs.nixlore.dev>
References: <169347@nixpkgs.nixlore.dev> <169347.rc856275494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169347#discussion_r857767447
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -17,8 +19,11 @@ in appimageTools.wrapType2 {
>      mv $out/bin/${name} $out/bin/${pname}
>  
>      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +
> +    # Adding --no-sandbox as a temporary fix https://github.com/NixOS/nixpkgs/pull/169347#issuecomment-1105507295
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'
> +      --replace 'Exec=AppRun' 'Exec=${pname} --no-sandbox'

Mhmm, that does seem a bit annoying. I saw the other PR that updates this used `extraPkgs = pkgs: with pkgs; [ wrapGAppsHook ];`, which would only do anything if it's an `nativeBuildInput` right? Wouldn't that work the same with `makeWrapper`?
