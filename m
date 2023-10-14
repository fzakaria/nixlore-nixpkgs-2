From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 12:48:50 +0000
Message-ID: <260006.rc1359372907@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359231232@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359231232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359372907
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> +        cfg = config.services.prosody;
> +      in
> +      {
> +        ${cfg.uploadHttp.domain} = {
> +          module = "http_upload";
> +          # these values are to preserve compatibility with this module pre nixos 23.11
> +          settings = {
> +            http_upload_file_size_limit = cfg.uploadHttp.uploadFileSizeLimit or "50 * 1024 * 1024";

I must have been tired when writing that code... I remember thinking "why aren't these integers in lua?" 😆

Good catch, thanks!
