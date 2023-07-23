From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sun, 23 Jul 2023 01:08:17 +0000
Message-ID: <244775.rc1271366076@nixpkgs.nixlore.dev>
In-Reply-To: <244775.rc1271321403@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev> <244775.rc1271321403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#discussion_r1271366076
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus-zmq/default.nix b/pkgs/development/libraries/xeus-zmq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "xeus-zmq";
> +    rev = "${version}";
> +    sha256 = "0m9g0fqm001d0jk91yk139d42azcinzhkqhaw7qhx3dh18zcsvcg";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cppzmq openssl libuuid xeus xtl zeromq ];
> +  propagatedBuildInputs = [ nlohmann_json ];

We don't have a style guide yet - there is a RFC in the queue: https://github.com/NixOS/rfcs/pull/101

The rationale here is to minimize the line count of  future patches.
If you separate the elements of a list per line, then future modifications will be clearly highlighted:
- A new dependency will be a green line with a plus sign
- A removed dependency will be a red line with a minus sign

On the other hand, putting everything on the same line removes such clues, generating a red and a green line with no distinction.
