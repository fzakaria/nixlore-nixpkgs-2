From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: don't produce non-free binaries by default
Date: Mon, 08 Nov 2021 14:02:12 +0000
Message-ID: <145072.rc744751784@nixpkgs.nixlore.dev>
In-Reply-To: <145072.patch.9b8fb32ad61f@nixpkgs.nixlore.dev>
References: <145072@nixpkgs.nixlore.dev> <145072.patch.9b8fb32ad61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145072#discussion_r744751784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
> @@ -56,11 +60,11 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://www.unix-ag.uni-kl.de/~massar/vpnc/";
>      description = "Virtual private network (VPN) client for Cisco's VPN concentrators";
> -    license = lib.licenses.gpl2Plus;
> +    license = if opensslSupport then licenses.unfree else licenses.gpl2Plus;

```suggestion
```
