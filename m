From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 05 Mar 2023 15:11:12 +0000
Message-ID: <187303.rc1125683617@nixpkgs.nixlore.dev>
In-Reply-To: <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1125683617
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```
       error: undefined variable 'PyChromecast'

       at /Users/atemu/.cache/nixpkgs-review/pr-218309-13/nixpkgs/pkgs/applications/graphics/displaycal/default.nix:32:5:

           31|     distro
           32|     PyChromecast
             |     ^
           33|     send2trash
```



```Suggestion
  propagatedBuildInputs = with python3Pkgs; [
```
