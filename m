From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 21:49:00 +0000
Message-ID: <108562.rc558610520@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558610520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
> @@ -0,0 +1,83 @@
> [...]
> +      done
> +
> +      # Re-write the octave-wide startup file (share/octave/site/m/startup/octaverc)
> +      # To point to the new local_list in $out
> +      addPkgLocalList $out ${octave}
> +
> +      wrapOctavePrograms "${stdenv.lib.concatStringsSep " " packages}"
> +     '' + postBuild;

```suggestion
       ${postBuild}
     '';
```

I think otherwise you need a final new line in your command. If I miss remembered ignore this.
