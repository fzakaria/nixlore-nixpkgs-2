From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 13:31:36 +0000
Message-ID: <113731.rc580250682@nixpkgs.nixlore.dev>
In-Reply-To: <113731.rc580110388@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev> <113731.rc580110388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#discussion_r580250682
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -15,20 +15,22 @@
> [...]
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "0idh8i71jivdjjs2y62l22yl3qxwgcr0hf53dad587bzgkkkr223";
> +    sha256 = "sha256-8Ql6tOvWOjAvMJA87WlT9TbpnbciBsjDxRuYlMVi/m8=";
>    };
>  
>    patches = [
> +    # Explicitly copy dbus files into the store dir

I agree with @turion that the comment just repeats the self-describing file name and doesn't add any value.

Please replace it with an explanation of why the patch is necessary, e.g. based on the corresponding commit's message (8d62a398a8460e1e89d8d9baf2c5b9c2aa75b9b6):

    Also move explicitly dbus configuration files to the store path rather than
    `/etc/dbus-1/services`.
