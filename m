From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 18:21:05 +0000
Message-ID: <191231.rc983889603@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982797359@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982797359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983889603
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/birdsitelive.nix b/nixos/tests/birdsitelive.nix
> @@ -0,0 +1,118 @@
> [...]
> +    };
> +  };
> +
> +  testScript = { nodes, ... }: ''
> +    start_all()
> +    birdsitelive.succeed(('echo F2SkZ6NNhuNjgbRVPHbYsOsJXpxKlCJxzS5xhkkw9RXuKq4hLL'
> +      ' | tr g5cd3Y1GroT9k42iPnK6sqHBfwSjuIVv0XAxtFNCQDUpLWzElORyZMaehJ8mb7'
> +      ' 0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'

> Are those dummy or real credentials?

These are real credentials. I requested them specifically for this test.

Obscuring them in this fashion does obviously not prevent them from being extracted, but this not my concern. If they are being (ab)used for something else, that would simply eat up the request quota for these credentials.

I would just like to prevent them from being detected by tools automatically scraping the web for them.
