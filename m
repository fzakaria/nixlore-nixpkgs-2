From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Wed, 20 Sep 2023 00:02:23 +0000
Message-ID: <253687.c1726697058@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-1726697058
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upgrade to 2.0.0 is broken, as the javascript files for the tracker (at least) are not built. See https://github.com/plausible/analytics/blob/master/Dockerfile#L33-L49 for how plausible builds those files for production

It's not only specific to this update. I'm getting this issue on the current version in `nixpkgs-unstable`.
```
Sep 20 02:51:28 manwe plausible-start[48481]: Request: GET /js/script.js
Sep 20 02:51:28 manwe plausible-start[48481]: ** (exit) an exception was raised:
Sep 20 02:51:28 manwe plausible-start[48481]:     ** (File.Error) could not read file stats "/nix/store/5as7qdkdv665s02ssmbnndw6v88294k4-plausible-1.5.1/lib/plausible-0.0.1/priv/tracker/js/plausible.js": no such file or directory
Sep 20 02:51:28 manwe plausible-start[48481]:         (elixir 1.14.5) lib/file.ex:408: File.stat!/2
Sep 20 02:51:28 manwe plausible-start[48481]:         (plug_cowboy 2.5.2) lib/plug/cowboy/conn.ex:41: Plug.Cowboy.Conn.send_file/6
Sep 20 02:51:28 manwe plausible-start[48481]:         (plug 1.13.6) lib/plug/conn.ex:453: Plug.Conn.send_file/5
Sep 20 02:51:28 manwe plausible-start[48481]:         (plausible 0.0.1) lib/plausible_web/plugs/tracker.ex:55: PlausibleWeb.Tracker.call/2
Sep 20 02:51:28 manwe plausible-start[48481]:         (plausible 0.0.1) lib/plausible_web/endpoint.ex:1: PlausibleWeb.Endpoint.plug_builder_call/2
Sep 20 02:51:28 manwe plausible-start[48481]:         (plausible 0.0.1) lib/plausible_web/endpoint.ex:1: PlausibleWeb.Endpoint."call (overridable 3)"/2
Sep 20 02:51:28 manwe plausible-start[48481]:         (plausible 0.0.1) lib/plausible_web/endpoint.ex:1: PlausibleWeb.Endpoint.call/2
Sep 20 02:51:28 manwe plausible-start[48481]:         (phoenix 1.6.6) lib/phoenix/endpoint/cowboy2_handler.ex:54: Phoenix.Endpoint.Cowboy2Handler.init/4
```

There's nothing in there already.
```
[azahi@manwe:~]$ tree -a /nix/store/5as7qdkdv665s02ssmbnndw6v88294k4-plausible-1.5.1/lib/plausible-0.0.1/priv/tracker/
/nix/store/5as7qdkdv665s02ssmbnndw6v88294k4-plausible-1.5.1/lib/plausible-0.0.1/priv/tracker/
└── js
    └── .gitkeep
```
