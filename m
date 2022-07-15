From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hasura-graphql-engine
Date: Fri, 15 Jul 2022 19:45:39 +0000
Message-ID: <181630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181630
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build hasura-graphql-engine

### Build log
```
error: builder for '/nix/store/lpi342mv7i6hkv4jx582mhds2413q762-graphql-engine-2.3.1.drv' failed with exit code 1;
       last 10 log lines:
       >        either ‘Autodocodec.disjointMatchChoiceCodec’,
       >               imported from ‘Autodocodec’ at src-dc-api/Autodocodec/Extended.hs:19:1-18
       >               (and originally defined in ‘Autodocodec.Codec’)
       >            or ‘Autodocodec.Extended.disjointMatchChoiceCodec’,
       >               defined at src-dc-api/Autodocodec/Extended.hs:111:1
       >     |
       > 131 |         disjointMatchChoiceCodec c (go l') $ \i -> case m i of
       >     |         ^^^^^^^^^^^^^^^^^^^^^^^^
       > [ 2 of 17] Compiling Hasura.Backends.DataConnector.API.V0.ConfigSchema ( src-dc-api/Hasura/Backends/DataConnector/API/V0/ConfigSchema.hs, dist/build/dc-api/Hasura/Backends/DataConnector/API/V0/ConfigSchema.o, dist/build/dc-api/Hasura/Backends/DataConnector/API/V0/ConfigSchema.dyn_o )
       > [ 3 of 17] Compiling Hasura.Backends.DataConnector.API.V0.Capabilities ( src-dc-api/Hasura/Backends/DataConnector/API/V0/Capabilities.hs, dist/build/dc-api/Hasura/Backends/DataConnector/API/V0/Capabilities.o, dist/build/dc-api/Hasura/Backends/DataConnector/API/V0/Capabilities.dyn_o )
       For full logs, run 'nix log /nix/store/lpi342mv7i6hkv4jx582mhds2413q762-graphql-engine-2.3.1.drv'. 
```
### Additional context
I launched the update.sh script to try to unbreak the build.

I had to manually replace the graphql parser hedgehog dep to hedgehog_1_1_1

Removed the first patch as it has been merged apparently.

I am now stuck on an ambiguous function call i am not sure how to fix it.

### Notify maintainers

@Lassulus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181630
