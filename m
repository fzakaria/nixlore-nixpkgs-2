From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: init at 1.17.0
Date: Sat, 24 Dec 2022 17:40:31 +0000
Message-ID: <207462.rc1056857991@nixpkgs.nixlore.dev>
In-Reply-To: <207462.rc1056828391@nixpkgs.nixlore.dev>
References: <207462@nixpkgs.nixlore.dev> <207462.rc1056828391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207462#discussion_r1056857991
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/weaviate/default.nix b/pkgs/servers/search/weaviate/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/weaviate-server $out/bin/weaviate
> +  '';
> +
> +  meta = with lib; {
> +    description = "The ML-first vector search engine";
> +    longDescription = ''
> +      Due to upstream making configuration via --config-file argument deprecated, configuration via

I agree it is not a longDescription. However, just running the binary without flags results in errors like 

```json
{"action":"config_load","config_file_path":"./weaviate.conf.json","level":"info","msg":"no config file specified, using default or environment based","time":"2022-12-24T23:00:00"}
```

Which suggests to the user about the `./weaviate.conf.json` file (also running `weaviate --help` does the same.)

However, when you try that you get a deprecation warning -

```json
{"deprecation":{"apiType":"Configuration","id":"config-files","locations":["--config-file=\"\""],"mitigation":"Configure Weaviate using environment variables.","msg":"use of deprecated command line argument --config-file","sinceTime":"2020-09-08T09:46:00.000Z","sinceVersion":"0.22.16","status":"deprecated"},"level":"warning","msg":"use of deprecated command line argument --config-file","time":"2022-12-24T23:03:39"}
```

To make it more user-friendly, this information should exist somewhere. In general, I think nix packages should have an optional `Notes` meta attribute. I agree longDescription does not fit that.

I will remove this anyway.
