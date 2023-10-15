From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 15 Oct 2023 01:09:37 +0000
Message-ID: <260006.rc1359694931@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359231232@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359231232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359694931
X-GitHub-Login: martinetd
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

Thanks!
The fix makes sense to me (I'd nitpick and rename __compat to __compat_int or something to hint at why we do this in the code, but it's probably fine)

And.. yeah, probably want to get rid of this next year; there's a huge wall of warnings when building one's config through these remaps so hopefully people will be encouraged to migrate faster than later (I sure will!)
