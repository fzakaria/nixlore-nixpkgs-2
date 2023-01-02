From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 14:08:42 +0000
Message-ID: <208723.rc1060054216@nixpkgs.nixlore.dev>
In-Reply-To: <208723.rc1060003521@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev> <208723.rc1060003521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#discussion_r1060054216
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

I agree. But isn't that already the case? 
From systemd.services.paperless-web:
`after = [ "paperless-scheduler.service" ];`

Or shall we add a `required` to the web-ui systemd service?
