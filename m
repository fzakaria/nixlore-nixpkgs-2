From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Wed, 26 Jan 2022 13:17:05 +0000
Message-ID: <139075.rc792624511@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r792624511
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -537,35 +430,234 @@ in
> [...]
> +          <link xlink:href="https://nixos.org/manual/nix/stable/#sec-conf-file"/> or
> +          <citerefentry>
> +            <refentrytitle>nix.conf</refentrytitle>
> +            <manvolnum>5</manvolnum>
> +          </citerefentry> for avalaible options.
> +          The value declared here will be translated directly to the key-value pairs
> +          Nix expects. This is much more flexible than the plethora of options
> +          under <option>nix.*</option>, but lacks any type checking.

```suggestion
          Nix expects.
```

We do have type checking for at least some options at eval time and more checking at build time.
And I don't think we need to explain the level of checking we do, especially if it's fairly good, which I think it is.
It's tempting to describe changes in the docs. I've certainly done so, but they should generally only reflect the current state.
