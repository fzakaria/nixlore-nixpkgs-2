From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 15 Oct 2023 00:53:48 +0000
Message-ID: <260006.rc1359693860@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359231232@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359231232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359693860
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

ok i pushed a hacky fix for this so the given config:
```
uploadHttp = {
  domain = "upload.example.org";
  # fallback to the default values which are strings representing math and ints...
};
```
produces the following output file:
```
Component "upload.example.org" "http_upload"
http_upload_expire_after = 60 * 60 * 24 * 7
http_upload_file_size_limit = 50 * 1024 * 1024
http_upload_path = "/var/lib/prosody"
```

i left this as a separate commit for now so it is easier to see what is going on

we should really drop support for this compat stuff in a release or two... it would be a shame to let this compat code sit around for the next 5 years :sweat:
