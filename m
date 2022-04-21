From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 21 Apr 2022 15:41:39 +0000
Message-ID: <169296.rc855329045@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc853430672@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc853430672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r855329045
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -0,0 +1,15 @@
> [...]
> +}:
> +
> +qtModule {
> +  pname = "qtdeclarative";
> +  qtInputs = [ qtbase qtshadertools ];
> +  propagatedBuildInputs = [ openssl python3 ];
> +  preConfigure = ''
> +    export LD_LIBRARY_PATH="$PWD/build/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

> That's frustrating: our CMake setup is supposed to handle that. slightly_frowning_face

Would you mind point me some direction for fixing that?
