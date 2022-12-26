From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scrcpy: 1.24 -> 1.25
Date: Mon, 26 Dec 2022 11:05:00 +0000
Message-ID: <207242.rc1057193686@nixpkgs.nixlore.dev>
In-Reply-To: <207242.patch.548e82d650b9@nixpkgs.nixlore.dev>
References: <207242@nixpkgs.nixlore.dev> <207242.patch.548e82d650b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207242#discussion_r1057193686
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -52,6 +53,9 @@ stdenv.mkDerivation rec {
>  
>      # runtime dep on `adb` to push the server
>      wrapProgram "$out/bin/scrcpy" --prefix PATH : "${platform-tools}/bin"
> +  '' + lib.optionals stdenv.isLinux ''
> +    substituteInPlace $out/share/applications/scrcpy-console.desktop \
> +      --replace "/bin/bash" "${bash}/bin/bash"

```suggestion
      --replace "/bin/bash" "${runtimeShell}"
```
