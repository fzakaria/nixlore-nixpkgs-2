From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 21 Nov 2022 17:32:37 +0000
Message-ID: <182360.rc1028345336@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc1027360412@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc1027360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1028345336
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,180 @@
> [...]
> +    # override defaults:
> +    # inject instance name into paths,
> +    # also avoid conflicts between user names and special dirs
> +    options.Out = lib.mkOption {
> +      type = lib.types.nullOr lib.types.singleLineStr;
> +      default = "/var/spool/cups-pdf-${name}/users/\${USER}";
> +      defaultText = "/var/spool/cups-pdf-{instance-name}/users/\${USER}";
> +      example = "\${HOME}/cups-pdf";

I'm not sure what you mean with this question.

The cups-pdf documentation of this config directive doesn't say anything specific about relative paths.  From looking at the code, I suspect a relative path would just be interpreted relative to the CWD.  According to the documentation (and code), `${HOME}` and `${USER}` are special tokens that will be expanded to the print job owner's home directory and name, respectively.  I expanded the documentation of that option a bit to explain it better.
