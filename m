From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] your-editor: init at 1203
Date: Mon, 25 Oct 2021 22:47:50 +0000
Message-ID: <142895.rc736020265@nixpkgs.nixlore.dev>
In-Reply-To: <142895.patch.ee6735ec2270@nixpkgs.nixlore.dev>
References: <142895@nixpkgs.nixlore.dev> <142895.patch.ee6735ec2270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142895#discussion_r736020265
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    '';
> +
> +  installPhase = ''
> +     patchShebangs install.sh
> +    ./install.sh -p $out
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    patchShebangs install.sh
    ./install.sh -p $out
    runHook postInstall
  '';
```
