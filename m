From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 16 Apr 2022 15:37:05 +0000
Message-ID: <119132.c1100691019@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1100691019
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done elixir in a while, those errors are weird to me.
Here is what I would try though.
I would maintain the mime override and add one for those two packages with something in the like of
```
          cfgFile = writeText "config.exs" ''
            use Mix.Config
            config :mime, :types, %{
              "application/activity+json" => ["activity+json"],
              "application/jrd+json" => ["jrd+json"],
              "application/ld+json" => ["activity+json"],
              "application/xml" => ["xml"],
              "application/xrd+xml" => ["xrd+xml"]
            }
          '';
        in ''
          mkdir config
          cp ${cfgFile} config/config.exs
        '';
```
either trying with just config.exs or with runtime.exs (for the dependency not compiling, :tesla and :plug)
(replace the :mime with the corresponding dependency name and you might need to adjust the map values as well).

the plug config should look like 
https://hexdocs.pm/plug/1.1.3/Plug.MIME.html
```
config :plug, :mimes, %{
  "application/vnd.api+json" => ["json-api"]
}
```

I would say just replace plug with tesla to have the tesla config style.

(config.exs should be enough, but runtime.exs might work if the former doesn't work.).
