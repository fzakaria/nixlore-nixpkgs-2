From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-identity: init at 2.45.0-0
Date: Tue, 30 Nov 2021 19:01:18 +0000
Message-ID: <146068.rc759576392@nixpkgs.nixlore.dev>
In-Reply-To: <146068.patch.fa93595ccb7c@nixpkgs.nixlore.dev>
References: <146068@nixpkgs.nixlore.dev> <146068.patch.fa93595ccb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146068#discussion_r759576392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    rm -rf usr/share/doc
> +
> +    # https://github.com/NixOS/nixpkgs/issues/42117
> +    sed -i -e 's/auth_self/yes/g' usr/share/polkit-1/actions/com.beyondidentity.endpoint.stepup.policy
> +
> +    cp -arv usr/{bin,share} $out
> +    cp -arv opt/beyond-identity/bin $out/opt/beyond-identity

```suggestion
    cp -ar usr/{bin,share} $out
    cp -ar opt/beyond-identity/bin $out/opt/beyond-identity
```
Lets not spam the build log with useless information.
