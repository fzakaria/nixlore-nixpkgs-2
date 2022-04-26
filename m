From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> unstable-2022-04-20
Date: Tue, 26 Apr 2022 14:34:21 +0000
Message-ID: <169347.rc858792032@nixpkgs.nixlore.dev>
In-Reply-To: <169347.rc856275494@nixpkgs.nixlore.dev>
References: <169347@nixpkgs.nixlore.dev> <169347.rc856275494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169347#discussion_r858792032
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

Unfortunately I still get a `wrapProgram: command not found`. I'm using `makeWrapper` as an input.
