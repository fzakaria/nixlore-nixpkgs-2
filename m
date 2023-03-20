From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 21:48:58 +0000
Message-ID: <221318.rc1142710535@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137536313@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137536313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142710535
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix

```
nix-shell -I nixpkgs=$(pwd) -p "matrix-synapse.overridePythonAttrs (oldAttrs: { propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ (with oldAttrs.passthru.optional-dependencies; [ postgres systemd url-preview user-search ]); })"
```

I think that would be a sensible feature set. It has a runtime closure of 560 MB. The current default package requires 577 MB, while the full package requires 589 MB. Not as big a difference as I initially assumed.

The increase up from 381 MB comes from
- systemd (+126 MB)
- user-search (+39 MB)
- postgresql (+17 MB)
- url-preview (+8 MB)
