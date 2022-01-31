From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 31 Jan 2022 08:32:26 +0000
Message-ID: <157329.rc795434715@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r795434715
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,67 @@
> [...]
> +The activation script is a bash script called to activate the new
> +configuration which resides in a NixOS system in `$out/activate`. Since its
> +contents are dependant on your system configuration, the contents may differ.
> +This chapter explains how the script works in general, and some common NixOS
> +snippets. Please be aware that the script is executed on every boot and system
> +switch, so tasks that can be performed in other places should be performed
> +there (for example creating a directory for service in the `preStart` of the
> +service).

```suggestion
there (for example creating directories for services in the service definition itself, either via systemd's `StateDirectory`, or `preStart`).
```

Let's make it more clear where this should happen, and encourage StateDirectory over PreStart.
