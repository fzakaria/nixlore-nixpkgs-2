From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ran: init at 0.1.6
Date: Thu, 02 Sep 2021 18:20:10 +0000
Message-ID: <136439.rc701321210@nixpkgs.nixlore.dev>
In-Reply-To: <136439.rc701009531@nixpkgs.nixlore.dev>
References: <136439@nixpkgs.nixlore.dev> <136439.rc701009531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136439#discussion_r701321210
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/ran/default.nix b/pkgs/servers/http/ran/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    simple = runCommand "ran-test" { } ''
> +      echo hello world > index.html
> +      ${ran}/bin/ran &
> +      [ "$(${curl}/bin/curl 127.0.0.1:8080)" == "hello world" ]
> +      kill %1
> +      ${ran}/bin/ran --version > $out
> +    '';
> +  };

Is that a race condition on not starting up fast enough? Would a `sleep 1` or similar help? Or is this something specific to those architectures?

Context: I've been starting to try and include tests and make things "auto-update" friendly. If it just isn't worth it, that's fine, but I'd prefer to find a way to allow them.
