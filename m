From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Tue, 17 Aug 2021 23:07:28 +0000
Message-ID: <134384.c900689386@nixpkgs.nixlore.dev>
In-Reply-To: <134384@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#issuecomment-900689386
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thank you for the idea.
Do you mean making it a submodule rather than just strings that get merged ?
In my experience, CaddyFile format is not so straightfoward as to be put in a submodule. But I might be missing something.
Here is how one of my confs looks like
```
    union.rocks www.union.rocks {
      import ban_bot
      import static_assets

      encode zstd gzip
      log 

      route /uploads/* {
        # will serve files inside the uploads directory
        root * /var/lib/union
        file_server
      }

      route @static_assets {
        root * ${config.services.union.instances.green.package}/lib/union-0.0.1/priv/static
        file_server
      }

      reverse_proxy 127.0.0.1:${toString config.services.union.instances.green.port}
    }
```

perhaps the keys of the configs could correspond to domains, but a config file with
```
   example.com
```
is still valid.
That's why I went for the same option of just merging strings.
I'm open to ideas though.
