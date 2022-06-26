From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Sun, 26 Jun 2022 20:11:03 +0000
Message-ID: <179155.rc906865515@nixpkgs.nixlore.dev>
In-Reply-To: <179155.patch.f7baa65db75b@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev> <179155.patch.f7baa65db75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#discussion_r906865515
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
> @@ -41,8 +41,11 @@ in
>          <emphasis>Note that this option does not create any certificates, nor
>          does it add subdomains to existing ones – you will need to create them
>          manually using <xref linkend="opt-security.acme.certs"/>. Additionally,
> -        you should probably add the <literal>caddy</literal> user to the
> -        <literal>acme</literal> group to grant access to the certificates.</emphasis>
> +        you should probably set the group of corresponding acme cert to
> +        <literal>caddy</literal>. If multiple services use the same cert, you can
> +        add the <literal>caddy</literal> user to the <literal>acme</literal> group

Yeah exactly this. We can help them along by defaulting to the `caddy` group for the required certs, as described in my other comment.
