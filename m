From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Sun, 08 Jan 2023 16:42:14 +0000
Message-ID: <207770.rc1064171494@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1064171494
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    substituteInPlace ZAPDTR/ZAPD/genbuildinfo.py \
> +      --replace "label = subprocess" "#label = subprocess" \
> +      --replace "+ label +" "+ \"${builtins.substring 0 7 src.rev}\" +"
> +
> +    # SHIPWRIGHT: Stop ship from looking at user dir for OTRs
> +    substituteInPlace soh/soh/OTRGlobals.cpp \
> +      --replace "std::string mqPath = Ship::Window::GetPathRelativeToAppDirectory(\"oot-mq.otr\");" "std::string mqPath = \"oot-mq.otr\";" \
> +      --replace "std::string ootPath = Ship::Window::GetPathRelativeToAppDirectory(\"oot.otr\");" "std::string ootPath = \"oot.otr\";"

It seems like this patch makes `soh.elf` look for the OTR's in the same directory as the executable, because of which we need to symlink the executable from a place containing the OTRs to `$out/bin`. It would be nice if we could set the correct path here and make the executable position independant.

```suggestion
    # SHIPWRIGHT: Look in the nix store for compiled OTR's instead of the users home directory
    substituteInPlace soh/soh/OTRGlobals.cpp \
      --replace 'std::string mqPath = Ship::Window::GetPathRelativeToAppDirectory("oot-mq.otr");' 'std::string mqPath = "${placeholder "out"}/share/oot-mq.otr";' \
      --replace 'std::string ootPath = Ship::Window::GetPathRelativeToAppDirectory("oot.otr");' 'std::string ootPath = "${placeholder "out"}/share/oot.otr";'
```

Then in `installPhase` below we can keep copying the OTR's to `$out/share`, but instead of wrapping `soh.elf` from `$out/share` -> `$out/bin` we could put it in `$out/bin` directly.
