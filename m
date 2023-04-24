From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 24 Apr 2023 14:31:45 +0000
Message-ID: <227946.rc1175377320@nixpkgs.nixlore.dev>
In-Reply-To: <227946@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1175377320
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nostr-rs-relay/default.nix b/pkgs/misc/nostr-rs-relay/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-gWYBpT5GYS5W7hCLV79UGYO/1H9KXfKd3mo+Nz+y2lA=";
> +  };
> +
> +  cargoSha256 = "sha256-V0lpeiiMznJTzCJWeNuXQLk7Hskxbu0eGFRK05p8MtM=";
> +
> +  buildInputs = [ openssl.dev ]
> +    ++ lib.optional stdenv.isDarwin [

```suggestion
    ++ lib.optionals stdenv.isDarwin [
```
https://github.com/NixOS/nixpkgs/blob/4a5817c44a62c415ce3ec24ff832d12108805012/lib/lists.nix#L257-L266
