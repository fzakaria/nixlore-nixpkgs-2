From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Fri, 16 Apr 2021 17:06:42 +0000
Message-ID: <113940.rc615001043@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.8b848a59b945@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.8b848a59b945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r615001043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee-get-addr b/nixos/modules/services/networking/bee/bee-get-addr
> @@ -0,0 +1,57 @@
> [...]
> +Prints the Bee node's Ethereum address."
> +    exit 1
> +fi
> +
> +sharedDataDir="@dataDir@"
> +dataDir="${sharedDataDir}/$1"
> +
> +if [[ ! $(id -u) -eq 0 ]]; then

```suggestion
if [[ $(id -u) -ne 0 ]]; then
```
