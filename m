From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sat, 09 Jan 2021 19:34:35 +0000
Message-ID: <106857.rc554463854@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc551013681@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc551013681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r554463854
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -244,7 +267,16 @@ let
> [...]
> +
> +      } // (optionalAttrs (data.webroot != null) {
> +        # Lego always tries to create .well-known/acme-challenge, but if webroot is owned
> +        # by the wrong user then it will crash and break cert renewal.
> +        ExecStartPre = "+" + pkgs.writeShellScript "acme-${cert}-make-webroot" ''
> +          mkdir -p '${data.webroot}/.well-known/acme-challenge'
> +          cd '${data.webroot}'
> +          chown 'acme:${data.group}' . .well-known .well-known/acme-challenge

Ok I ran into an issue implementing this. In the acme test suite, the configured webroot is `/var/lib/acme/.acme-challenge`, which is [the default](https://github.com/NixOS/nixpkgs/blob/9622a8981bc71964b6364bbf3115c65b2352875c/nixos/modules/services/web-servers/nginx/vhost-options.nix#L72). With the removal of tmpfiles, neither nginx nor the acme module create this folder if it does not exist. This is a problem because systemd will not create source folders for bind paths if they do not exist, generating the following error (which is misleading... it _is_ a source directory problem):
```
webserver # [   12.092725] systemd[872]: acme-a.example.test.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp/webroot: No such file or directory
```
Note that the preStart script I wrote uses `mkdir -p` which circumvents this issue. I also tried an inverse symlink, where I created a pseudo-webroot inside `/var/lib/acme/.lego/${cert}/webroot`, and then linked it to the service's `/tmp` folder, and then linked the acme-challenge folder from the pseudo-webroot into the real webroot. I encountered some 404's 
during renewal which I believe were due to permission errors, but I didn't investigate further as I realised this would not work if more than one cert shared the same webroot.

In terms of chowning webroot, I gave this a bit of thinking and came up with a better solution. If the webroot should be owned by acme, then it should have permission to create it too. This is true if it resides in /var/lib/acme, as it does by default. I moved this script into the main start script and removed the chown of webroot. I kept chown for the other 2 folders in case the configured group changes (e.g. switching web servers).
