From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Sat, 22 Jan 2022 13:05:41 +0000
Message-ID: <148175.rc790140959@nixpkgs.nixlore.dev>
In-Reply-To: <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r790140959
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    makeWrapper ${electron}/bin/electron $out/bin/abricotine \
> +      --run "${exec_script}/bin/exec_script $out" \
> +      --add-flags $out/opt/abricotine/resources/app.asar
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Could you add `meta.mainProgram`?
