From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Mon, 21 Jun 2021 06:58:49 +0000
Message-ID: <97365.rc655120984@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc654744655@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc654744655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r655120984
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    icoFileToHiColorTheme $out/src/app/Protege.ico $pname $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Ontology editor and framework for building intelligent systems";
> +    license = lib.licenses.bsd2;

According to the relevant [manual section](https://nixos.org/manual/nixpkgs/stable/#var-meta-license), a list is used to indicate that different parts of the package are licensed differently. I agree that this can be confusing, but the solution would be to improve the meta-attribute themselves.

Also, as far as I understand the license field is used by binary caches to determine if a package can be cached and redistributed. If one of the licenses is "unfree", then I suppose the whole package would be marked "uncacheable" as to comply to licensing regulations.
