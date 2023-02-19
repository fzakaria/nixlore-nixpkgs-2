From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 19 Feb 2023 22:42:16 +0000
Message-ID: <216245.rc1111336042@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1111322788@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1111322788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111336042
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/pam.patch b/pkgs/applications/system/howdy/pam.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/howdy/src/pam/main.cc
> ++++ b/howdy/src/pam/main.cc
> +@@ -46,7 +46,7 @@ const auto DEFAULT_TIMEOUT =
> +     std::chrono::duration<int, std::chrono::milliseconds::period>(100);
> + const auto MAX_RETRIES = 5;
> + const auto PYTHON_EXECUTABLE = "python3";
> +-const auto COMPARE_PROCESS_PATH = "/lib/security/howdy/compare.py";
> ++const auto COMPARE_PROCESS_PATH = "./howdy/compare.py";

The second approach worked.
