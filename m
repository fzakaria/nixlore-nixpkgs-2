From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Fri, 31 Jul 2020 16:28:23 +0000
Message-ID: <94329.rc463709755@nixpkgs.nixlore.dev>
In-Reply-To: <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev> <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#discussion_r463709755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      name = "nuget-${name}-${version}.nupkg";
> +      url = "https://www.nuget.org/api/v2/package/${name}/${version}";
> +      inherit sha256;
> +    };
> +  }
> +  );
> +
> +  patches = [ ./log.patch ]; # Without this, Ryujinx tries to write logs to the nix store. This patch makes it write to the directory Ryujinx is launched from.

Is there anyway to get them to log to a normal directory on the platform? E.g. XDG on linux, whatever is used on windows?
