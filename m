From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Thu, 25 Feb 2021 12:38:39 +0000
Message-ID: <114181.rc582799721@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581482631@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581482631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r582799721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, requests
> +, requests-mock
> +, requests_oauthlib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ring_doorbell";
> +  version = "0.6.2";

Home Assistant is pinning the releases. The problem is that bots could pick it up as outdated and then it will be updated anyways.

With my "Home Assistant hat" on:

I try to keep the requirements of Home Assistant as up-to-date as possible but I don't have access to every IoT device or service that is integrated. If you have a Ring device then please consider to update the [`ring` integration](https://github.com/home-assistant/core/blob/dev/homeassistant/components/ring/manifest.json#L5) to 0.7.0. This way all Ring users could benefit. Thanks.
