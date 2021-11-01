From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Mon, 01 Nov 2021 14:25:45 +0000
Message-ID: <144119.rc740252619@nixpkgs.nixlore.dev>
In-Reply-To: <144119.patch.23640799a356@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev> <144119.patch.23640799a356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#discussion_r740252619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -21,6 +21,19 @@
>  
>  let
>    defaultOverrides = [
> +    # aiounify 29 breaks integration tests
> +    (self: super: {
> +      aiounifi = super.aiounifi.overridePythonAttrs (oldAttrs: rec {
> +        version = "28";

[29](https://github.com/home-assistant/core/blob/2021.11.0b3/requirements_all.txt#L258) will not be part of 2021.11.0. So it make sense to override it now.
