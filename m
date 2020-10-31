From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-profile: init at 0.9.1
Date: Sat, 31 Oct 2020 11:42:21 +0000
Message-ID: <102212.rc515488489@nixpkgs.nixlore.dev>
In-Reply-To: <102212.patch.a2c2a8e8877a@nixpkgs.nixlore.dev>
References: <102212@nixpkgs.nixlore.dev> <102212.patch.a2c2a8e8877a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102212#discussion_r515488489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-profile/default.nix b/pkgs/development/ocaml-modules/mirage-profile/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ cstruct lwt ];
> +
> +  meta = {
> +    description = "Collect runtime profiling information in CTF format";
> +    homepage = "https://github.com/mirage/mirage-profile";
> +    license = lib.licenses.bsd2;
> +    maintainers = [ lib.maintainers.vbgl ];
> +  };

```suggestion
  meta = with lib; {
    description = "Collect runtime profiling information in CTF format";
    homepage = "https://github.com/mirage/mirage-profile";
    license = licenses.bsd2;
    maintainers = with maintainers; [ vbgl ];
  };
```
