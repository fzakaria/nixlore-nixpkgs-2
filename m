From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Tue, 11 Jan 2022 16:45:47 +0000
Message-ID: <153896.rc782339247@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.2913e23931dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782339247
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      print(f'Open "{dataset_dir}/vis/" to see visualize result.')
> +    '';
> +  in ''
> +    TEMPDIR=$(mktemp -d)
> +    pushd $TEMPDIR
> +      cp -r ${bpycv_example_data} example_data
> +      chmod +w -R example_data
> +      blender -b -P ${testScript}

```suggestion
      blender -b -P ${./bpycv-test-scripy.py}
```

If a separate file.
