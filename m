From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: Support environmentFile
Date: Sat, 31 Oct 2020 13:10:27 +0000
Message-ID: <97933.r521138577@nixpkgs.nixlore.dev>
In-Reply-To: <97933@nixpkgs.nixlore.dev>
References: <97933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97933#pullrequestreview-521138577
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for you contribution :+1:
I have some suggestions for adding the environment file:
* as in the `codimd` module, I find it very important to make it clear to users, that the specified path for `environmentFile` needs to be available on the same host, the corresponding service is running on (when used with Nixops for example).
* instead of using `/tmp` with `PrivateTmp`, I'd suggest using a service-specific `RuntimeDirectory` with `RuntimeDirectoryMode` set to `0700`, an example of this is in the `murmur` module.
* to make injecting additional environment files easier for more advanced use-cases, I suggest to make `EnvironmentFile` a list of files by default (using `mkIf (cond) [ cfg.environmentFile ];`) for easier option value merging.
* also when `envsubst` was new to me and I was just given the same short description about how replacement of option values works, it didn't make it clear to me how the Nix config and environmentFile actually needed to be structured for it to work together, hence the longer description in the mentioned `codimd` module with a short example for each.

(Note that I also think the mentioned points also apply to the alertmanager module, for which I should probably open a PR soon)
