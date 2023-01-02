From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 14:13:13 +0000
Message-ID: <208723.rc1060056574@nixpkgs.nixlore.dev>
In-Reply-To: <208723.rc1060003521@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev> <208723.rc1060003521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#discussion_r1060056574
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -26,6 +26,9 @@ import ./make-test-python.nix ({ lib, ... }: {
>          # Wait until server accepts connections
>          machine.wait_until_succeeds("curl -fs localhost:28981")
>  
> +    with subtest("Task-queue gets ready"):

But maybe it's better to keep both services separated.
- Simpler code
- The webinterface stays functional on task-queue errors

I'll let you decide.
