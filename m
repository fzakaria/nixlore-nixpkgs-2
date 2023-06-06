From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Tue, 06 Jun 2023 21:49:13 +0000
Message-ID: <234347.r1466173357@nixpkgs.nixlore.dev>
In-Reply-To: <234347@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#pullrequestreview-1466173357
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of adding a new `hashFn` parameter, the `zipHash` parameter could be set to an attributeset:

```
zipHash = {
  x86_64-linux = "sha256-6WNrkp5ZtQM0CxWjDsGchpIObSXI56Zmef6QlNYmvsg";
};
```

Then, access it as:

```
if lib.isAttrs zipHash then
  zipHash.${stdenvNoCC.targetPlatform.system} or throw "unsupported system";
else zipHash
```
