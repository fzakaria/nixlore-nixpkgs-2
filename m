From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:43:48 +0000
Message-ID: <158486.rc901014159@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +          rm "$filePath"
> +        fi
> +      done
> +    ''}
> +
> +    ${lib.optionalString (!withoutSuid) ''
> +      chmod 755 $out/libexec/${projectName}/bin/starter-suid
> +    ''}

```suggestion
```
Is the executable bit missing? Then we should do ``chmod +x``. All files in the nix store are always world readable, so the X55 part is not doing anything. Also removing suid bits is not necessary.
