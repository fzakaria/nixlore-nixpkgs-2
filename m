From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] react-native-debugger: fix rpath
Date: Mon, 21 Nov 2022 22:10:49 +0000
Message-ID: <193191.rc1028560718@nixpkgs.nixlore.dev>
In-Reply-To: <193191.patch.64a6249fc9fa@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev> <193191.patch.64a6249fc9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191#discussion_r1028560718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
> @@ -59,6 +64,8 @@ in stdenv.mkDerivation rec {
>        --set-rpath ${rpath}:$out/lib \
>        $out/share/react-native-debugger
>  
> +    wrapProgram $out/share/react-native-debugger --add-flags --no-sandbox

```suggestion
    wrapProgram $out/share/react-native-debugger \
      --add-flags --no-sandbox
```
we usually do this to make it a little bit clearer
