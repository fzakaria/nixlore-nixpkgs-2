From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Tue, 04 Oct 2022 14:36:25 +0000
Message-ID: <194420.r1130085624@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#pullrequestreview-1130085624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oops, there are a few more `elasticsearch-oss` references out there.

```
pkgs/top-level/all-packages.nix
6181-
6182-  elasticsearchPlugins = recurseIntoAttrs (
6183-    callPackage ../servers/search/elasticsearch/plugins.nix {
6184:      elasticsearch = elasticsearch-oss;

nixos/tests/graylog.nix
8-
9-    services.mongodb.enable = true;
10-    services.elasticsearch.enable = true;
11:    services.elasticsearch.package = pkgs.elasticsearch-oss;

nixos/tests/parsedmarc/default.nix
84-            };
85-          };
86-
87:          services.elasticsearch.package = pkgs.elasticsearch-oss;
--
159-                };
160-              };
161-
162:              services.elasticsearch.package = pkgs.elasticsearch-oss;
