From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 09:36:27 +0000
Message-ID: <154113.rc780756547@nixpkgs.nixlore.dev>
In-Reply-To: <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.patch.40a35299fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780756547
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
> @@ -153,6 +164,48 @@ in {
> [...]
> +in {
> +  options.services.echo = {
> +    items = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "a%Nything" "lang=\${LANG}" ";" "/bin/sh -c date" ];
> +      description = "Items to echo to the journal.";
> +    };
> +  };

This is rather elaborate. I appreciate that it's complete, but I don't think it needs to be.
