From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 30 Aug 2022 16:07:38 +0000
Message-ID: <144455.rc958675740@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r958675740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://binaries.twingate.com/client/linux/DEB/${version}/twingate-amd64.deb";
> +    sha256 = "b308c422af8a33ecd58e21a10a72c353351a189df67006e38d1ec029a93d5678";
> +  };
> +
> +  buildInputs = [ curl libnl udev cryptsetup ];
> +  nativeBuildInputs = [ dbus dpkg autoPatchelfHook ];

```suggestion
  nativeBuildInputs = [ dbus dpkg autoPatchelfHook ];

  buildInputs = [ curl libnl udev cryptsetup ];
```
Why do we need dbus in nativeBuildInputs?
