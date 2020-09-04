From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vsci: init at 7.0.12
Date: Fri, 04 Sep 2020 19:18:18 +0000
Message-ID: <97054.rc483805487@nixpkgs.nixlore.dev>
In-Reply-To: <97054.rc483799707@nixpkgs.nixlore.dev>
References: <97054@nixpkgs.nixlore.dev> <97054.rc483799707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97054#discussion_r483805487
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vcsi/default.nix b/pkgs/tools/video/vcsi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    parsedatetime
> +    nose
> +  ];
> +
> +  postInstall = with stdenv.lib; ''
> +    wrapProgram $out/bin/vcsi \
> +      --prefix PATH : ${makeBinPath [ ffmpeg ]}
> +  '';

I also removed wrapProgram from nativeBuildInputs
