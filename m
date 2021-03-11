From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 17:29:08 +0000
Message-ID: <108414.rc592558576@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568034947@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568034947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r592558576
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +        data = remote.read(4096)
> +        if not data:
> +            break
> +        hasher.update(data)
> +    return hasher.hexdigest()
> +
> +
> +# Fetching extensions

I factored out the code into `fetch_extensions`, the remaining bits live inside `if __name__ == "__main__":`.
