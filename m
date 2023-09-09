From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Sat, 09 Sep 2023 21:41:25 +0000
Message-ID: <253909.rc1320657185@nixpkgs.nixlore.dev>
In-Reply-To: <253909.rc1320631109@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.rc1320631109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320657185
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    cp -r adapters $out/share/
> +    makeWrapper ${jre}/bin/java $out/bin/trimmomatic \
> +      --add-flags "-cp $out/share/trimmomatic-${version}.jar org.usadellab.trimmomatic.Trimmomatic"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

I see plenty of packages with `meta = with lib;` pattern. Is there something wrong with it? Or I didn't do it correctly? I think it makes it clearer, no?
