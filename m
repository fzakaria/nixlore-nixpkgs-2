From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 07:44:55 +0000
Message-ID: <260006.rc1359231232@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359231232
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

Not sure if it matters but setting these as string make them quoted in config:
```
-    http_upload_file_size_limit = 10485760
-    http_upload_expire_after = 60 * 60 * 24 * 7
+http_upload_expire_after = "60 * 60 * 24 * 7"
+http_upload_file_size_limit = "10485760"
```
We might need to make these integers somehow...? need to check how prosody handles that.

(Not using default, this is my config:)
```
    uploadHttp = {
      domain = "tmp.xxx";
      # Prosody's HTTP parser limit on body size
      uploadFileSizeLimit = "10485760";
      userQuota = 100 * 1024 * 1024;
      uploadExpireAfter = "60 * 60 * 24 * 7";
      httpUploadPath = "/var/lib/prosody/upload";
    };
```
