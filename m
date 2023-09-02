From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 02 Sep 2023 00:54:49 +0000
Message-ID: <251687.rc1313671608@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1313603944@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1313603944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313671608
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +
> +    # Speeds things up a little bit when resuming a session
> +    ssl_session_timeout 1d;
> +    ssl_session_cache shared:MozSSL:10m;
> +    ssl_session_tickets off;
> +
> +    ssl_protocols TLSv1.2 TLSv1.3;
> +    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;

I wasn't sure about this when I trimmed down the example config but it actually works fine!
gixy etc doesn't complain about it either.

I agree we'll want to remove all this fluff if we "nixos-ify" the config; my thinking at this stage was to keep the config as close as possible to the upstream's example config (that they use in their docker container), as described in the config above the config, and that we can improve this in a second stage.

I had a look at the config history (been running cryptpad for ~3 years now with something similar to this block in my own config without much issue) and it really doesn't change much so if we stick to this maintenance itself isn't going to be too bad (just replicate the change as they happen upstream on each update); but it's a disservice to users of the module so we'll most likely want to do as you describe in the long run.
I'm not sure on what timing is best though.
