From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 07 Dec 2021 10:05:15 +0000
Message-ID: <141883.rc763833265@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.fd756a5fd183@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.fd756a5fd183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r763833265
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
> @@ -10,6 +10,9 @@
>  , mpv
>  , opencv4
>  , qtbase
> +, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase

fixme: dependencies are not propagated from qtbase to qimgv

```nix
# qtbase
{
  propagatedBuildInputs = [
    vulkan-headers
    libxkbcommon
    libGL # effectively the same as libglvnd
    # ...
  ];
```

```nix
# qimgv
{
  buildInputs = [
    qtbase
    # ...
  ];
```
