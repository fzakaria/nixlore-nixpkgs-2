From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Thu, 28 Jan 2021 01:55:41 +0000
Message-ID: <107478.rc565767226@nixpkgs.nixlore.dev>
In-Reply-To: <107478.rc548911634@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.rc548911634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r565767226
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rm $out/lib/insync/libQt5*
> +    sed -i 's|/usr/lib/insync|/lib/insync|' "$out/bin/insync"
> +    wrapQtApp "$out/lib/insync/insync"
> +  '';
> +
> +  postPatch = ''
> +    substituteInPlace usr/bin/insync --replace /usr/lib/insync $out/usr/lib/insync
> +  '';

done
