From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains-ng: fix build on aarch64-darwin
Date: Thu, 13 Jan 2022 08:04:11 +0000
Message-ID: <154790.rc783713540@nixpkgs.nixlore.dev>
In-Reply-To: <154790.patch.89b41c0f3184@nixpkgs.nixlore.dev>
References: <154790@nixpkgs.nixlore.dev> <154790.patch.89b41c0f3184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154790#discussion_r783713540
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -14,11 +15,19 @@ stdenv.mkDerivation rec {
>      sha256 = "128d502y8pn7q2ls6glx9bvibwzfh321sah5r5li6b6iywh2zqlc";
>    };
>  
> +  # regression introduced just before v4.15, should be removed in v4.16
> +  patches = [

```suggestion
  patches = [
    # Fix build on aarch64-darwin, should be removed in v4.16
    # https://github.com/rofl0r/proxychains-ng/issues/400
```
