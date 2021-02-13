From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:31:00 +0000
Message-ID: <112972.rc575634409@nixpkgs.nixlore.dev>
In-Reply-To: <112972.rc575632062@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.rc575632062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575634409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -1,31 +1,48 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i 's/\(.*\)==.*/\1/' requirements.txt
> +  '';
>  
>    propagatedBuildInputs = [ opuslib protobuf ];
>  
> +  checkInputs = [ pytest pycrypto ];

Works without it, so I don't think it's needed
