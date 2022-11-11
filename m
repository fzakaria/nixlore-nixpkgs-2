From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Fri, 11 Nov 2022 12:50:51 +0000
Message-ID: <195376.c1311662791@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#issuecomment-1311662791
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dendrite needs at minimum the following config to start up:
```
global:
  server_name: something
  private_key: /path/to/private_key.pem
media_api
  base_path: /path/to/media_store
```
PLUS the `connection_string` keys, either the global one or all of the others for the different APIs. Keeping only required options in the module config, we could remove from `services.dendrite.settings`: 
  + `global.trusted_third_party_id_servers`
  + `sync_api.search`
  + `client_api.registration_disabled`

We could even remove all options in `settings` I guess, though maybe it's good to keep the required ones. Note that `client_api.registration_disabled` is [true by default](https://github.com/matrix-org/dendrite/blob/0782011f54dca98d96a8c5a78f68569ed045892a/setup/config/config_clientapi.go#L72) in dendrite, even if the key is omitted from the config.
