From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Sun, 08 Jan 2023 17:08:57 +0000
Message-ID: <207770.rc1064174697@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1064174697
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    # SHIPWRIGHT: Stop ship from looking at user dir for OTRs
> +    substituteInPlace soh/soh/OTRGlobals.cpp \
> +      --replace "std::string mqPath = Ship::Window::GetPathRelativeToAppDirectory(\"oot-mq.otr\");" "std::string mqPath = \"oot-mq.otr\";" \
> +      --replace "std::string ootPath = Ship::Window::GetPathRelativeToAppDirectory(\"oot.otr\");" "std::string ootPath = \"oot.otr\";"
> +
> +    # Copy Rom(s) to OTRExporter for asset generation.
> +    ln -s ${ootRom} OTRExporter/oot.z64
> +    ${lib.optionalString enableDualMqRom "ln -s ${ootMqRom} OTRExporter/oot-mq.z64" }

If `ootRom`is a master quest variant, shouldn't it be copied to `oot-mq.64` as well?
