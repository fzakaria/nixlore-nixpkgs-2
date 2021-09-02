From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ran: init at 0.1.6
Date: Thu, 02 Sep 2021 18:03:17 +0000
Message-ID: <136439.rc701310345@nixpkgs.nixlore.dev>
In-Reply-To: <136439.rc701009531@nixpkgs.nixlore.dev>
References: <136439@nixpkgs.nixlore.dev> <136439.rc701009531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136439#discussion_r701310345
X-GitHub-Login: figsoda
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

```suggestion
  CGO_ENABLED = 0;

  # Set a variety of useful meta variables for stamping the build with.
  ldflags = [
    "-X" "main._version_=v0.1.6"
    "-X" "main._branch_=master"
  ];
```
