From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 03:24:10 +0000
Message-ID: <207115.rc1055051571@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054884569@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054884569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055051571
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
> @@ -0,0 +1,241 @@
> [...]
> +    certutil -d $out -N -f $out/pwdfile
> +    chmod 644 $out/*.db
> +    certutil -d $out -A -f $out/pwdfile -n "${cfg.realm} IPA CA" -t CT,C,C -i ${cfg.certificate}
> +  '';
> +
> +in {
> +  options = {
> +    ipa = {

It's not really a service though. It's a part of the machine definition. It defines that the machine connects to the freeipa server and uses it for logon etc.
