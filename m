From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Sun, 27 Jun 2021 15:46:19 +0000
Message-ID: <128262.rc659340470@nixpkgs.nixlore.dev>
In-Reply-To: <128262.patch.baef5fe2a14b@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.patch.baef5fe2a14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r659340470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +      while IFS= read -r -d $'\0' file; do
> +        patchelf --set-rpath $out/awsvpnclient:${libPath} "$file"
> +      done < <(find $out/awsvpnclient -name '*.so' -print0)
> +
> +      for prog in "$out/awsvpnclient/AWS VPN Client" \
> +                  "$out/awsvpnclient/Service/ACVC.GTK.Service"
> +      do

```suggestion
      for prog in $out/awsvpnclient/AWS VPN Client $out/awsvpnclient/Service/ACVC.GTK.Service; do
```
