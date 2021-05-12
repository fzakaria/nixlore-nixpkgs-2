From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 11:45:31 +0000
Message-ID: <122607.rc630966247@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.00abc69da3e6@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.00abc69da3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630966247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  checkInputs = [
> +    pretend
> +    pytestCheckHook
> +  ];
> +
> +  makeWrapperArgs = [
> +    ''--prefix PATH : ${patchelf}/bin''

```suggestion
    "--prefix PATH : ${lib.makeBinPath [ patchelf ]}"
```
