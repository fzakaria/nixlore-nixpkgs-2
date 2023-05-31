From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Wed, 31 May 2023 19:58:35 +0000
Message-ID: <218450.rc1212247324@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1212247324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --replace '"env"' '"${coreutils}/bin/env"' \
> +      --replace 'cmd!("direnv"' 'cmd!("${direnv}/bin/direnv"'
> +  '';
> +
> +  checkFlags = [
> +    # Skip the test_plugin_list_urls as it uses the .git folder, which
> +    # is excluded by default from Nix.
> +    # see for reference: https://github.com/jdxcode/rtx/blob/main/default.nix

```suggestion
    # Requires .git directory to be present
```
