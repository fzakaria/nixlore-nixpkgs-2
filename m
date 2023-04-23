From: "rogarb" <rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toot: 0.34.1 -> 0.36.0
Date: Sun, 23 Apr 2023 08:01:02 +0000
Message-ID: <227688.rc1174531192@nixpkgs.nixlore.dev>
In-Reply-To: <227688.rc1174479319@nixpkgs.nixlore.dev>
References: <227688@nixpkgs.nixlore.dev> <227688.rc1174479319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227688#discussion_r1174531192
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo   = "toot";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-5LTd3FPodYxMm4zZJsAfO0O1Y0AXUxaz+ZtEh6b5Etw=";
> +    sha256 = "sha256-gEQA9PASSKAMqulOaK8ynBXX7BdptY1uwdS1tOf3/Jc=";
>    };
>  
> -  nativeCheckInputs = with python3Packages; [ pytest ];
> +  checkInputs = with python3Packages; [ pytest ];

[edit: I mixed up `nativeCheckInputs` and `checkInputs` in my reply] 
[edit2: I shouldn't work on this when I just woke up]

Thank you for your feedback.

On my system, I get this same error when using `nativeCheckInputs` and switching to `checkInputs` fixes it. I use the package in an overlay.

I will change this back to `nativeCheckInputs` and see what happens.

BTW is there a way I can test changes on the build system without modifying my PR or is it the recommended way?
