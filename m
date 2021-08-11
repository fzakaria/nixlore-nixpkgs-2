From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: 1.39.0 -> 1.40.0
Date: Wed, 11 Aug 2021 10:33:09 +0000
Message-ID: <132559.r727320206@nixpkgs.nixlore.dev>
In-Reply-To: <132559@nixpkgs.nixlore.dev>
References: <132559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132559#pullrequestreview-727320206
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test is failing:

```
serverpostgres # [    7.829342] matrix-synapse-pre-start[919]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 16: import: command not found
serverpostgres # [    7.830922] matrix-synapse-pre-start[920]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 17: import: command not found
serverpostgres # [    7.832440] matrix-synapse-pre-start[921]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 18: import: command not found
serverpostgres # [    7.834346] matrix-synapse-pre-start[922]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 19: from: command not found
serverpostgres # [    7.835843] matrix-synapse-pre-start[923]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 21: from: command not found
serverpostgres # [    7.837369] matrix-synapse-pre-start[924]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 22: from: command not found
serverpostgres # [    7.838910] matrix-synapse-pre-start[925]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 23: from: command not found
serverpostgres # [    7.840128] matrix-synapse-pre-start[926]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 24: from: command not found
serverpostgres # [    7.841611] matrix-synapse-pre-start[927]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 26: import: command not found
serverpostgres # [    7.843014] matrix-synapse-pre-start[928]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 27: import: command not found
serverpostgres # [    7.844254] matrix-synapse-pre-start[929]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: line 28: from: command not found
serverpostgres # [    7.845611] matrix-synapse-pre-start[918]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/homeserver: line 29: syntax error near unexpected token `('
serverpostgres # [    7.847239] matrix-synapse-pre-start[918]: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/.homeserver-wrapped: /nix/store/4yx53c2gzh4vck6n27sb17jg88nhq45i-matrix-synapse-1.40.0/bin/homeserver: line 29: `from synapse.api.urls import ('

```

Seems as if `$out/bin/homeserver` (the wrapper) tries to execute the wrapped script as bash code.
