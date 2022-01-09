From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 11:09:15 +0000
Message-ID: <154113.rc780767014@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc780756547@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc780756547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780767014
X-GitHub-Login: pennae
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

cut it down by a lot now, leaving only the script, arguments, and a service definition that doesn't also exhibit the unescaped behaviour.
