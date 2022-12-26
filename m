From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:20:34 +0000
Message-ID: <207770.rc1057302641@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057302641
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +      --replace "Ship::Window::GetPathRelativeToAppDirectory(\"oot.otr\");" "(\"./oot.otr\");" \
> +      --replace "Ship::Window::GetPathRelativeToAppDirectory(\"mods\");" \
> +        "((std::string) std::getenv(\"HOME\")) + \"/.local/share/shipofharkinian/mods\";"
> +  '';
> +
> +  buildPhase = ''
> +    # Generate Ninja project
> +    cmake -H. -Bbuild-cmake -GNinja -DCMAKE_BUILD_TYPE:STRING=Release

Why is this done manually? Adding `ninja` to `nativeBuildInputs` automatically sets the `-GNinja` flag in `cmakeConfigurePhase`, it seems like there is no reason not to use that.

In addition, overriding `buildPhase` does not seem great. CMake can take care of the configuring and building (done on this line and 145 now) automatically, it does not look like we're requiring non-standard behaviour.
