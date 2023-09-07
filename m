From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Thu, 07 Sep 2023 21:59:53 +0000
Message-ID: <253579.rc1319155331@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317270397@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317270397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1319155331
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "/usr/local" $out
> +  '';
> +
> +  buildPhase = ''
> +    make DESTDIR=$out install
> +  '';
> +
> +  installCheckPhase = ''

Oh sorry, I mistook the earlier question as asking if there'd be anything we could do inside a pre or post installCheck phase instead of just adding a `runHook` for them. I'll add `runHook preInstallCheck` and `runHook postInstallCheck`.
