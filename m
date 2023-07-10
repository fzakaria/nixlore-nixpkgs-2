From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Mon, 10 Jul 2023 00:05:26 +0000
Message-ID: <242534.rc1257572944@nixpkgs.nixlore.dev>
In-Reply-To: <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1257572944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    unzip $src
> +    mkdir -p $out
> +    mkdir -p $out/{bin,lib/${binaryName}}
> +    mv BloodHound-linux-x64/* $out/lib/${binaryName}
> +    chmod +x $out/lib/${binaryName}/${binaryName}
> +
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +       $out/lib/${binaryName}/${binaryName}

```suggestion
    unzip $src
    mkdir -p $out/{bin,lib/BloodHound}
    mv BloodHound-linux-x64/* $out/lib/BloodHound
    chmod +x $out/lib/BloodHound/BloodHound

    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
       $out/lib/BloodHound/BloodHound
```
