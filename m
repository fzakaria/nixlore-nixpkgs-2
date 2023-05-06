From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Sat, 06 May 2023 14:38:16 +0000
Message-ID: <228506.rc1186706001@nixpkgs.nixlore.dev>
In-Reply-To: <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1186706001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -0,0 +1,69 @@
> [...]
> +    mkdir -p $out/share/polkit-1/actions
> +    cp ./legion_gui.policy $out/share/polkit-1/actions/legion_gui.policy
> +
> +    substituteInPlace \
> +      $out/share/polkit-1/actions/legion_gui.policy \
> +      --replace \
> +        "/usr/local/bin/legion_gui" \
> +        "$out/bin/legion_gui"

```suggestion
      --replace "/usr/local/bin/legion_gui" "$out/bin/legion_gui"
```
nit
