From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Tue, 12 Jul 2022 13:05:34 +0000
Message-ID: <181211.rc918945601@nixpkgs.nixlore.dev>
In-Reply-To: <181211.patch.29461af54232@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev> <181211.patch.29461af54232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#discussion_r918945601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    xcbutilwm
> +    p7zip
> +    wayland
> +  ];
> +
> +  libPath = "$out/opt/Webex/lib:"
> +    + "$out/opt/Webex/bin:"
> +    + lib.makeLibraryPath buildInputs;

```suggestion
  libPath = "$out/opt/Webex/lib:$out/opt/Webex/bin:{lib.makeLibraryPath buildInputs}";
```
