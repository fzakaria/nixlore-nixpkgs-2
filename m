From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Fri, 01 Sep 2023 06:48:27 +0000
Message-ID: <244803.r1606339318@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#pullrequestreview-1606339318
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [Immich requires a reverse proxy](https://github.com/immich-app/immich/blob/41461e0d5dde9675d462af8bbe30c58975dd754e/docs/docs/administration/reverse-proxy.md#reverse-proxy). The module needs to handle that. This prevents the webapp from doing pretty much anything other than displaying the registration screen because the API is unavailable (reverse proxy needs to redirect it to `IMMICH_SERVER_URL`).
* The ML package is broken because our onnx still requires protobuf3. It can be built against pythonPackages.protobuf 4 but only when that package is supplied with `protobuf3_21` which uses an older version of `abseil-cpp`.  
  Additionally, it now requires open-clip-torch which seems to have a hard dependency on protobuf3 :/  
  At this point, I'd just mark the ML package as broken and disable the service by default. It's a very desirable feature but not core to the app, so that would be fine IMO.
* The user is required to set up postgres and typesense themselves. I don't know how this is handled in other modules but I think this should at least be mentioned in the `.enable` option but perhaps also offer an optional sane default config.
