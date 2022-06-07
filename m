From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Tue, 07 Jun 2022 08:24:27 +0000
Message-ID: <170641.rc890925458@nixpkgs.nixlore.dev>
In-Reply-To: <170641.rc890289663@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.rc890289663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r890925458
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A prompt theme engine for any shell";
> +    homepage = "https://ohmyposh.dev/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ shrykewindgrace ];
> +    # it should on darwin, too, but I do not have the expertise to make it work on nix
> +    platforms = platforms.linux;

> Maybe add a short comment about the error.
> 

I will, thanks.


However, why did you propose to change to `platforms = platforms.darwin;`? If I understand correctly, that would restrict this derivation to darwin, which we want to avoid. Did you mean something like `broken = platforms.darwin`?
