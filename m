From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-resurrect: init at 1.4.3
Date: Wed, 16 Dec 2020 19:50:08 +0000
Message-ID: <104324.rc544578222@nixpkgs.nixlore.dev>
In-Reply-To: <104324.rc530057710@nixpkgs.nixlore.dev>
References: <104324@nixpkgs.nixlore.dev> <104324.rc530057710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104324#discussion_r544578222
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3-resurrect.nix b/pkgs/applications/window-managers/i3/i3-resurrect.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0h181frdwpqfj9agw43qgicdvzv1i7xwky0vs0ksd8h18qxqp4hr";
> +  };
> +
> +  propagatedBuildInputs = [ click psutil xprop natsort i3ipc xdotool importlib-metadata ];
> +  doCheck = false;

I'm not sure why it fails if there is `$HOME` is unwriteable, but you can put a simple comment as `# no tests`. But, it's fairly common on python packages in NixOS to put this:

https://github.com/NixOS/nixpkgs/blob/644a7468b4a2a6b85f157b68986ea98f4d078760/doc/languages-frameworks/python.section.md#L635-L655
