From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Mon, 15 May 2023 21:18:52 +0000
Message-ID: <231989.rc1194372699@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1194372699
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +
> +  nativeBuildInputs = [ pip bumpversion wheel watchdog ];
> +
> +  meta = with lib; {
> +    description = "Cross-platform Python bindings for the NI GPIB and linux-gpib C interfaces";
> +    homepage = https://github.com/tivek/gpib_ctypes/;

this needs to be a string, when trying to build this derivation

```
 error: URL literals are disabled

       at /home/kirillvr/.cache/nixpkgs-review/pr-231989-3/nixpkgs/pkgs/development/python-modules/gpib-ctypes/default.nix:30:16:

           29|     description = "Cross-platform Python bindings for the NI GPIB and linux-gpib C interfaces";
           30|     homepage = https://github.com/tivek/gpib_ctypes/;
             |                ^
           31|     license = licenses.gpl2Only;

```
