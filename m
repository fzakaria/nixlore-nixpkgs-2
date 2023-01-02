From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 13:54:50 +0000
Message-ID: <208723.rc1060047371@nixpkgs.nixlore.dev>
In-Reply-To: <208723.rc1060003521@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev> <208723.rc1060003521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#discussion_r1060047371
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -26,6 +26,9 @@ import ./make-test-python.nix ({ lib, ... }: {
>          # Wait until server accepts connections
>          machine.wait_until_succeeds("curl -fs localhost:28981")
>  
> +    with subtest("Task-queue gets ready"):

The `paperless-web.service` is started by `paperless-scheduler.service`. Independently, `paperless-consumer.service` and `paperless-task-queue.service` are also started by `paperless-scheduler.service`. 
All of them are needed for the consumption by the web-ui. I'm not too sure whether adding `paperless-task-queue.service` to `after` of `paperless-web.service` is needed here.

I guess an argument would be that `paperless-web.service` will fail to start, if the consumption pipeline is not up and running..
