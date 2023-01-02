From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 14:19:40 +0000
Message-ID: <208723.rc1060059918@nixpkgs.nixlore.dev>
In-Reply-To: <208723.rc1060003521@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev> <208723.rc1060003521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#discussion_r1060059918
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

I just thought about it a bit more. There is an edge case, where the web-ui can function without (any) consumer: 
If just reading and editing the metadata of files, but without consuming of new files.
When we add `requires = [ "paperless-task-queue.service" "paperless-consumer.service" "paperless-scheduler"] ` to `systemd.services.paperless-web` we force the `web`unit to have those available, or fail.

Are we fine with that?

Edit:
Oh, sorry. I didn't refresh and just saw your comment.
I'll add the comment to the test and leave the `web` unit alone, ok?
