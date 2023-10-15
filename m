From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 15 Oct 2023 00:02:04 +0000
Message-ID: <260006.rc1359690072@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359231232@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359231232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359690072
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

This one might require an explicit cast in the mkChangedOptionModule as the old setting was a string; it's not just defaults...
Unfortunately `lib.toInt "2 * 3"` fails because 2 * 3 isn't a plain int, so I'm not quite sure how to fix that :/

(also can't seem t be able to resolve/unresolve these conversations, so hope you see this :grin:)
