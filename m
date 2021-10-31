From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sun, 31 Oct 2021 21:17:30 +0000
Message-ID: <143756.rc739877355@nixpkgs.nixlore.dev>
In-Reply-To: <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739877355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +            '';
> +
> +          homepage = "https://github.com/rupa/z";
> +          license = l.licenses.wtfpl;
> +          platforms = l.platforms.all;
> +          maintainers = [ l.maintainers.ursi ];
> +        };
> +    }

```suggestion
  meta = with lib; {
    description = "A simple cd-like command that makes it very easy to go to any location you've cd'd to in the past";
    longDescription = ''
      Tracks your most used directories, based on 'frecency'.

      After  a  short  learning  phase, z will take you to the most 'frecent'
      directory that matches ALL of the regexes given on the command line, in
      order.

      For example, z foo bar would match /foo/bar but not /bar/foo.
    '';
    homepage = "https://github.com/rupa/z";
    license = licenses.wtfpl;
    platforms = platforms.all;
    maintainers = [ maintainers.ursi ];
  };
}
```
