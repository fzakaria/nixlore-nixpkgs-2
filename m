From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 4.6.2 -> 5.0.3
Date: Wed, 03 Nov 2021 09:56:31 +0000
Message-ID: <144266.rc741768256@nixpkgs.nixlore.dev>
In-Reply-To: <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
References: <144266@nixpkgs.nixlore.dev> <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144266#discussion_r741768256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -1,105 +1,90 @@
> [...]
> -      mkdir -p $out/share/applications
> -      mv Mattermost.desktop $out/share/applications/Mattermost.desktop
> -      substituteInPlace \
> -        $out/share/applications/Mattermost.desktop \
> -        --replace /share/mattermost-desktop/mattermost-desktop /bin/mattermost-desktop
> +    mkdir -p "$out/bin"
> +    ln -s $out/share/mattermost-desktop/mattermost-desktop \
> +      $out/bin/mattermost-desktop

```suggestion
    ln -s $out/share/mattermost-desktop/mattermost-desktop $out/bin/mattermost-desktop
```
