From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 02:44:57 +0000
Message-ID: <195271.rc990884899@nixpkgs.nixlore.dev>
In-Reply-To: <195271@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r990884899
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/supported-hashes.py b/nixos/modules/config/supported-hashes.py
> @@ -0,0 +1,60 @@
> [...]
> +        return True
> +
> +    return scheme not in good_schemes
> +
> +
> +users = set()
> +try:
> +    with open("/etc/shadow", "r") as fd:

I should probably grab `getent shadow` to account for other lookups. But is crypt even involved in that case? :thinking:
