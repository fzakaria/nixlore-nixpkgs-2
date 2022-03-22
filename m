From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: deduplicate VLANs
Date: Tue, 22 Mar 2022 13:14:51 +0000
Message-ID: <165268.rc832161814@nixpkgs.nixlore.dev>
In-Reply-To: <165268.rc832158671@nixpkgs.nixlore.dev>
References: <165268@nixpkgs.nixlore.dev> <165268.rc832158671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165268#discussion_r832161814
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -55,6 +55,7 @@ def __init__(
>          tmp_dir = get_tmp_dir()
>  
>          with rootlog.nested("start all VLans"):
> +            vlans = list(dict.fromkeys(vlans))

That sounds even better. I'll make the change.
