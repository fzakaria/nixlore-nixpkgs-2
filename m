From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> unstable-2022-04-20
Date: Fri, 22 Apr 2022 14:38:51 +0000
Message-ID: <169347.rc856299159@nixpkgs.nixlore.dev>
In-Reply-To: <169347.rc856275494@nixpkgs.nixlore.dev>
References: <169347@nixpkgs.nixlore.dev> <169347.rc856275494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169347#discussion_r856299159
X-GitHub-Login: WolfangAukang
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

Here is the thing: To do this, you need to run wrapProgram into a `nativeBuildInputs` list so it can be recognized for its usage on the phase. As this is an AppImage, I'm not sure of the correct approach, as `nativeBuildInputs` is an anonymous function at this scope. That's why I only wrapped the desktop file.

One plan is to try using `stdenv.mkDerivation`, ~but I haven't found an example of this with AppImages.~ and I've found an example with `blockbench-electron`, going to try it
