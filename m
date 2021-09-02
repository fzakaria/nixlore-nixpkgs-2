From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ran: init at 0.1.6
Date: Thu, 02 Sep 2021 13:55:59 +0000
Message-ID: <136439.rc701108339@nixpkgs.nixlore.dev>
In-Reply-To: <136439.rc701009531@nixpkgs.nixlore.dev>
References: <136439@nixpkgs.nixlore.dev> <136439.rc701009531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136439#discussion_r701108339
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

The ldflags are to have some parity with upstream’s build.py and better version information embedded into the binary. 

The CGO option is to build a native Go binary, not strictly necessary, but useful for small/simple projects. 

I guess the install phase isn’t needed? I didn’t try without it and just put it there by default.
