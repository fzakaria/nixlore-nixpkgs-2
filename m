From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Mon, 11 Apr 2022 19:08:57 +0000
Message-ID: <168288.rc847650963@nixpkgs.nixlore.dev>
In-Reply-To: <168288.rc847587003@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.rc847587003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r847650963
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -1,32 +1,30 @@
> [...]
>    testScript = ''
> -    import json
> +    machine.wait_for_unit("paperless-consumer.service")
>  
> -    machine.wait_for_unit("paperless-ng-consumer.service")
> -
> -    with subtest("Add a document via the file system"):
> +    with subtest("Create test doc"):

Thanks for catching this. History rewrites across renames can be tricky sometimes.
