From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Sat, 12 Mar 2022 08:30:13 +0000
Message-ID: <162593.rc825268752@nixpkgs.nixlore.dev>
In-Reply-To: <162593.rc818938973@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.rc818938973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r825268752
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
>      unzip $out/lib/javafx-web-17.0.1-linux.jar libjfxwebkit.so -d $out/lib/
>  
>      wrapProgram $out/bin/JabRef \
> -      --prefix PATH : ${lib.makeBinPath [ xdg_utils ]} \
> +      --prefix PATH : ${lib.makeBinPath ([] ++ lib.optionals stdenv.isLinux [ xdg_utils ])} \

> > so there seems to be some impurity ..
> 
> What should I do in such a case...

This seems to be the culprit:
```
gradle --no-daemon downloadDependencies
```
 You need to produce some sort of lockfile for the dependencies.
There's either gradle2nix or you can try an approach similar to the one used at status.im:
https://drive.google.com/file/d/1Ti0wppMoj40icCPdHy7mJcQj__DeaYBE/view?usp=sharing slide 20 (this is linked from https://our.status.im/reproducable-builds-with-nix/ where you can also find the link to the accompanying youtube vid).
The resulting nix/json/whatever file with unique identifiers of Gradle deps needs then be added to nixpkgs.
