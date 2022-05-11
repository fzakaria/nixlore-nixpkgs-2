From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 11 May 2022 17:17:04 +0000
Message-ID: <171220.rc870564592@nixpkgs.nixlore.dev>
In-Reply-To: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r870564592
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -374,6 +381,222 @@ in {
> [...]
> +          example = "smtp";
> +          description = ''
> +            ${uiClashWarning}
> +
> +            The mail server mode.
> +
> +            Further details about this setting can be found in the
> +            <link xlink:href="${mailUpstreamManualUrl}">upstream documentation</link>.

Perhaps define this entire paragraph as a variable rather than just the URL, since it is all repeated.

To make the code even dryer, you could define a function which takes the main paragraph as an argument:
```nix
mainDescription: ''
  ${uiClashWarning}

  ${mainDescription}

  Further details about this setting can be found in the
  <link xlink:href="https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/email_configuration.html">upstream documentation</link>.
''
```
