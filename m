From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.4.9 -> 2.5.0
Date: Fri, 06 Nov 2020 14:26:53 +0000
Message-ID: <103019.rc518784677@nixpkgs.nixlore.dev>
In-Reply-To: <103019.patch.414c8b3e90bc@nixpkgs.nixlore.dev>
References: <103019@nixpkgs.nixlore.dev> <103019.patch.414c8b3e90bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103019#discussion_r518784677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
> @@ -1,64 +1,95 @@
> [...]
>  
> -  buildInputs = [ lzo openssl ]
> -                  ++ optionals stdenv.isLinux [ pam iproute ]
> -                  ++ optional useSystemd systemd
> -                  ++ optional pkcs11Support pkcs11helper;
> +        configureFlags = [
> +        ]
> +        ++ optionals withIpRoute [

```suggestion
        configureFlags = optionals withIpRoute [
```
